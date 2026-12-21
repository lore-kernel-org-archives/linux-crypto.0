Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835955;
	b=VzGzl2YOURQHoO65Y+bKSyEwJuKJV14WPyQBnFUhYlSrgkBSCPCUHi/4Lpd9YYxMKgwo
	 gW50oeCuzcSTUQFCUfkCE8mXLFg4KOejfbbUbO2FmTYwDEPIm7NZ7gyZVZaGRtZR1Cutj
	 zZFi2teOCHqo5qr5Gr4DpgCSSHfdKOu1Pfga82Bj1omAHbr0Qqf3lzKUbk6d2PRZ/cj2f
	 2cQpIVVGNMxbGFU5rbjO+kyMDK8BiOvLqaEI9RvR/bvA0cyN/3YYm00cSufgQuqhilQkM
	 tKaBgtucLDOWyI2U2B7G7KeziaFpl+k2JREp8MvbIl6y0VCYIVdVY9Oo8rIN+AeNdwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835955;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yQODyjWvDe5boC3ux3vb2yLVqpQcJhzMHcaxQg5mzik=;
	b=GbPSlgdSsNnPtmwQwJpMnr5CjIRp7sQ4su4KfNKBx3PhMNDVju5yz8J9RkMHwhB/TF7t
	 U8jhQSG/uAFHE3TrXliLCfCwWWVsDR514g3kWbcrzXaEIEc/1lFtRu2m0i8x1UIzaKmZJ
	 KCo1EEEj/wlt5byUxXhnFaO2x0rF6CSArUnFjFWnUCvPn8SNbPTSuNtyIog/UNbSDJx6z
	 RRUSZDwycxgnQmXhxWxLePbfhXbmtwUnjLsY5b/ojHvWf3UFzS/hNwwKF/jmS/JBX2WOi
	 0KCoERX96MZh2h7P1dyMyJbcz+/EWJkHXRdOmIxo+KGxkbNbk2lptHxujHtWYo/BzPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lg44w+3V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id ACFDC606A335;
	Mon, 21 Dec 2026 06:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lg44w+3V
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BDBE11F000DB;
	Mon, 21 Dec 2026 06:52:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835955;
	bh=yQODyjWvDe5boC3ux3vb2yLVqpQcJhzMHcaxQg5mzik=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lg44w+3VLTq/YIkFH/6VesaFwi4+qy0TPSPlUC4eZOYt6ahIExx6xsMRv9nl0VFGp
	 YGyU7PRIYWbobapgZVbOTBb7I5q1ayhT1yURC/3LmdyLgX0E5SjOqmTkkhv0qYViRA
	 B/KbtAjgMs3kPhKKX7plcjzaTbAtECeWW1wiWTCTjoWmsSnm6bkYTjN9DcX4cs5vKX
	 bXMRdDKZ5APLaHFA0xsUiuXQjWLXhCdI19YuyolTQAQlV8gascFFS1pK7gfDbW+Vb+
	 4E9bPU7Usl4qbOEWWNxL1gi2yqeo6/HNrEloXN/w7vv7Gcb6VN3v1MhFi/B2LqdE4n
	 8/aKYZM3llUHA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH v3 08/15] tpm2-sessions: Drop TPM2_NAME_SIZE
Date: Mon, 21 Dec 2026 08:51:42 +0200
Message-ID: <20261221065150.3010904-9-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221065150.3010904-1-jarkko@kernel.org>
References: <20261221065150.3010904-1-jarkko@kernel.org>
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

TPM2_NAME_SIZE duplicates TPM2_NULL_NAME_SIZE. Use the latter for
chip->null_key_name and use the size of the array in null_name_show().
Express both TPM2_NULL_NAME_SIZE and TPM2_MAX_NAME_SIZE as the size of
the algorithm ID plus the corresponding digest size.

Reviewed-by: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-sysfs.c |  9 ++++-----
 include/linux/tpm.h          |  8 +-------
 include/linux/tpm_command.h  | 14 +++-----------
 3 files changed, 8 insertions(+), 23 deletions(-)

diff --git a/drivers/char/tpm/tpm-sysfs.c b/drivers/char/tpm/tpm-sysfs.c
index e6fbbe573d7b..1606f6d85ea3 100644
--- a/drivers/char/tpm/tpm-sysfs.c
+++ b/drivers/char/tpm/tpm-sysfs.c
@@ -305,12 +305,11 @@ static ssize_t null_name_show(struct device *dev, struct device_attribute *attr,
 			      char *buf)
 {
 	struct tpm_chip *chip = to_tpm_chip(dev);
-	int size = TPM2_NAME_SIZE;
+	char *end;
 
-	bin2hex(buf, chip->null_key_name, size);
-	size *= 2;
-	buf[size++] = '\n';
-	return size;
+	end = bin2hex(buf, chip->null_key_name, sizeof(chip->null_key_name));
+	*end++ = '\n';
+	return end - buf;
 }
 static DEVICE_ATTR_RO(null_name);
 #endif
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index 1dccc157360a..7e672a6ae0a2 100644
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
diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index b52f03442418..01fcf591f9c7 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -435,17 +435,9 @@ struct tpm2_context {
  */
 #define TPM2_MAX_DIGEST_SIZE	SHA512_DIGEST_SIZE
 
-/*
- * A TPM name digest i.e., TPMT_HA, is a concatenation of TPM_ALG_ID of the
- * name algorithm and hash of TPMT_PUBLIC.
- */
-#define TPM2_MAX_NAME_SIZE	(TPM2_MAX_DIGEST_SIZE + 2)
-
-/*
- * Fixed define for the size of a name.  This is actually HASHALG size
- * plus 2, so 32 for SHA256
- */
-#define TPM2_NULL_NAME_SIZE	34
+/* An object Name contains the algorithm ID followed by the public area digest. */
+#define TPM2_MAX_NAME_SIZE	(sizeof(u16) + TPM2_MAX_DIGEST_SIZE)
+#define TPM2_NULL_NAME_SIZE	(sizeof(u16) + SHA256_DIGEST_SIZE)
 
 /*
  * The maximum number of PCR banks.
-- 
2.47.3

