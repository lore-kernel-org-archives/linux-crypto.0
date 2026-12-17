Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466125;
	b=GvOBOZVPP3WNa/tk2yCMSMcZWrzC9jdOzTQ3a8NVQKuij0cwJyfKYenK4SGeaU7oTS0H
	 0ELtB1nXEmlrPX7YtWVcdgj1m/zcXQ50S6guLihflh5vqwt2ceyKhLSZ9KZDDynuRG/Hm
	 Pt8Nc59mMKyT00myLYW0sLvq0I1LbhZeDaukt0/MwkV0wBbEdD1uuKsMVN8IYrdL1cRNS
	 1wUh81g6gPAoXwLpJ0tPwPcVkSiJpe9+C6fAXquBRmq9ElL01aYfblNQIQAqii9Z6RERJ
	 oqenM/6qFdTewpdth3AmXP9J457KFPBEB7APmWp2rsuZ1yaYrF08vNq5XrmeMr6eAbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466125;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iiM9Rf/KgA9cJLYUIrrJujQx8gjoWodB1gYER1x8Lds=;
	b=HxYFnkm1v31+OqZ2/p1pw9AwP/AWPkN9mqKV3osOdoTK+otZPmrbveizyj+LQ+CvE91f
	 ugh28hQZ2DK6advSVwQEU/qh2M/38KpJRPcwvbJwmcqdY+G9a72vA31plbKmYjDjic89E
	 GWSkrYy3R1WvwqLc08uDNyfyjr02vh/VjSvVrwHIG8g97tDMYuTFXz+JnGwjfOGqMZdlS
	 9aOdgA9xM00Qn8YKW7obhH5RUapwqjsm52v4d8tFnn7moHt9gxtmBMCR1Vr8nr4ede/l1
	 kC5IJFtlvpbfa9lkYwl+/ULtAXUa3PqNIXqMbhpGgmHgLuuh6ADgINctE+bUYWcUVXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iagiSA4l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 10BD3606A322;
	Thu, 17 Dec 2026 00:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iagiSA4l
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0572A1F01579;
	Thu, 17 Dec 2026 00:08:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466124;
	bh=iiM9Rf/KgA9cJLYUIrrJujQx8gjoWodB1gYER1x8Lds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iagiSA4lkLgrkCHiEDYW8dPtRI1ZTW7M0VbqAVosKw0j2Ywbw1yM49Dz+3yO0SM7a
	 UuU2v7qAMB9IIRM3AaG+qilIidQZZ51P0KJTCCWO/2z2413KGgh9Rg3KY7BB92nexm
	 qo1PXdAlMFL2FaOho+lU21FTo2ujiv314WAIx0DWbuvAbdt4Qv9eWu9fX6oCqHrA/i
	 7V4cKReJPiJNnlgG3y2R10F6tn4uGrQqwTLIwGvXMMOlPfBRGNOTt5C3c2GnFwFccz
	 7BxOJRof5H13/vZE6ShciEWWvZ/tcKtDLWpk+Aiaz2M2781h4H/peC4PC7MUa4nPAD
	 bGEkDH0dePdRw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jarkko Sakkinen <jarkko@kernel.org>,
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
	Hannes Reinecke <hare@kernel.org>,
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
Subject: [PATCH v4 09/37] tpm2-sessions: Drop TPM2_NAME_SIZE
Date: Thu, 17 Dec 2026 02:07:34 +0200
Message-ID: <20261217000802.3450604-10-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217000802.3450604-1-jarkko@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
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

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

TPM2_NAME_SIZE conflates the size of the NULL primary's name with the
maximum size of an object name. Use TPM2_NULL_NAME_SIZE for the former and
TPM2_MAX_NAME_SIZE for the name buffers in struct tpm2_auth.

Reviewed-by: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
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

