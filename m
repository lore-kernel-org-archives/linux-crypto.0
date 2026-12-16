Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454916;
	b=JGLtposNdi90Qxeudfuk/DF+lHluBVm0BFuPWSCmq9kdMcYYEroa7mUQIZXDNFyUL0cp
	 uGz4lTGaDEU0MEN8FHmh4UO9p2LJvViSXB85cVgRrlJCURvCm+m/+ooKePDTPV5oooqyZ
	 KUHs8cbHZORz7itstCukn+21aNT2XAgKyfBK6DJHZKLXaSzWZq7tEXXtjQqNBAkWJVMjI
	 9hCm87NXWEezL1P0iM0vim1uttRFctC30c7FVVOHgTkBtgaZd0X/A851oLydh2RW691hQ
	 m149PQmb5o9vAMwHPhgQfDE7YPOqHT87yLOTDWc6jBnPer5JvjmKak0aD0Clls8N9BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454916;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=k8yPsrStBjlAqO8jSWYt89JuJiv+o9REmmf0xQ2Qxvc=;
	b=QUNV5zBFIHbBEWNJo+eKfWnd4sTS3c2NbvTahxwBg6uF1rfM6tg4EAgpCyJgH0JprCUR
	 sG6sZj8c+hqAMzJFi/xl0c1D511qesPkVYEnEjw66KFBM3wdSJ08pSQhXIXdqZomtq5JZ
	 h6ndUdVbsFc0R6TYxfEUm4/5xJ2dD2gTtbV52YuOHfWU/xiDdYu0vhoAal/SH2sfufu5Z
	 l216Fj4UDP8qKIWb9LlVIfmoWcbuVQAwvABw3SZNxSFM9EWZ4Nfhq4g0BbaC9j3eQmXQe
	 9SgkbSRYebiSIczY8JzCAGpDMMWS5+G6d3/ixmjSE+ycYwPCZO6jyhFF5YclKk31M3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUNDYph9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 53A0F606BFCC;
	Wed, 16 Dec 2026 21:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUNDYph9
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 248AD1F00936;
	Wed, 16 Dec 2026 21:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454915;
	bh=k8yPsrStBjlAqO8jSWYt89JuJiv+o9REmmf0xQ2Qxvc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lUNDYph9etWVdatX8+kAlBwlBXGSKbMVwk2ZIT2+t+rP5aYvaDUr3rZWoB87keVkZ
	 UAiUAwM7Av80GSS55U/XG9q9nwhdm1+fn2udKLxlDS/PPK/gu7ShQ+dtRtg59JXngH
	 ibssls2DdpkqoexZPRVgBWGHPwrbzGdh+Kr7VH+kBliSvrkY31EP76Ei8dtohgor+0
	 eLL9DuoLhkm5c2GOb4MCPzwvKdewiAUlgKsGQyagK38554kkZa/SYdnB8crisdyhCo
	 lMZGSg76TqTpRsinxpFhz9jJ5/P2HqcysHWcia1MfPDYmJuVioTRtNPftaIwKpTo7s
	 X135r/qTsN+Uw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH v3 09/37] tpm2-sessions: Drop TPM2_NAME_SIZE
Date: Wed, 16 Dec 2026 23:00:43 +0200
Message-ID: <20261216210111.2704474-10-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216210111.2704474-1-jarkko@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

TPM2_NAME_SIZE conflates the size of the NULL primary's name with the
maximum size of an object name. Use TPM2_NULL_NAME_SIZE for the former and
TPM2_MAX_NAME_SIZE for the name buffers in struct tpm2_auth.

Reviewed-by: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm-sysfs.c     | 2 +-
 drivers/char/tpm/tpm2-sessions.c | 2 +-
 include/linux/tpm.h              | 8 +-------
 3 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/drivers/char/tpm/tpm-sysfs.c b/drivers/char/tpm/tpm-sysfs.c
index 88914d605fc9..533b0ae63541 100644
--- a/drivers/char/tpm/tpm-sysfs.c
+++ b/drivers/char/tpm/tpm-sysfs.c
@@ -305,7 +305,7 @@ static ssize_t null_name_show(struct device *dev, struct device_attribute *attr,
 			      char *buf)
 {
 	struct tpm_chip *chip = to_tpm_chip(dev);
-	int size = TPM2_NAME_SIZE;
+	int size = TPM2_NULL_NAME_SIZE;
 
 	bin2hex(buf, chip->null_key_name, size);
 	size *= 2;
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 3b4fd4bcb36c..20b27653c28e 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -136,7 +136,7 @@ struct tpm2_auth {
 	 * handle, but they are part of the session by name, which
 	 * we must compute and remember
 	 */
-	u8 name[AUTH_MAX_NAMES][2 + SHA512_DIGEST_SIZE];
+	u8 name[AUTH_MAX_NAMES][TPM2_MAX_NAME_SIZE];
 	u16 name_size_tbl[AUTH_MAX_NAMES];
 };
 
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index b2721ff238d1..a169db8005e6 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -95,12 +95,6 @@ struct tpm_chip_seqops {
 /* Fixed define for the curve we use which is NIST_P256 */
 #define EC_PT_SZ	32
 
-/*
- * fixed define for the size of a name.  This is actually HASHALG size
- * plus 2, so 32 for SHA256
- */
-#define TPM2_NAME_SIZE	34
-
 /*
  * The maximum size for an object context
  */
@@ -168,7 +162,7 @@ struct tpm_chip {
 	/* saved context for NULL seed */
 	u8 null_key_context[TPM2_MAX_CONTEXT_SIZE];
 	 /* name of NULL seed */
-	u8 null_key_name[TPM2_NAME_SIZE];
+	u8 null_key_name[TPM2_NULL_NAME_SIZE];
 	u8 null_ec_key_x[EC_PT_SZ];
 	u8 null_ec_key_y[EC_PT_SZ];
 	struct tpm2_auth *auth;
-- 
2.47.3

