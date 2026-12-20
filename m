Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734346;
	b=BqsQ58+eTXhhN1VbaAze0lDzimgsR2FUL7sCQ/0MUH+2HQIctJMKcujrP5+xYu/0k5y5
	 vMA7W+2N0zubeTyz81QUPBfMdMhtcu+4+RsDlwQVVf/x3oVBUnwaRTlcmL9hyrXfuiIvL
	 XbDgpsRgc51tCsb4v7o55cobUbz1messRefEo99FfyASZdhYvkmZs9gFkNn4JTVLedCwn
	 bof1aRt1cVNFaYKNf1zSXk1WHBJzx4l1YL6uOiTj+hydSpKBCpgMb+vhLYKd4nxVTh2LJ
	 7PoiXX9xcwIKJR+ZW8Hl0Uis43gupLQOQG66hJGgRupSR983DDLkPhb/GZ9iqSaoKoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MgQgqOBJO7V3EaZjWfeieLwbJb+1/0VxOLO0aTWPoKs=;
	b=PPbXTSM7eflob3Q1GoxRqAKYvak52leHE7wW8vaHGeny7u+wM3tkfF1RLvz64KMWHVHf
	 ClbvI7kAWFTJid/o7Gxm2DZSYs4Caf8dCGfz4IJXr7EEIRjqo8WUsOuwfScriY1cJCB/t
	 iCCR48Zevj+cIVLQiW6KGtdAyP/xJBFfctmj7haFjc2aS3f6eDVCUWwu21I6cK9Ka1IvA
	 hh+qV0d50b9keeDzYY8FMEovPaMVzi8vqrC6P1yi6UnlQxz3bD/GpQ1p3k77mC+x7A8h1
	 SJVTvvZg6VP8w3UZKOOAgReePq9Zkfx7UuA/qK1uMvxA3Pk+C90ASNscellExRbJMIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCDcRTrq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C4374606A680;
	Sun, 20 Dec 2026 02:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCDcRTrq
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 13A611F000DB;
	Sun, 20 Dec 2026 02:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734346;
	bh=MgQgqOBJO7V3EaZjWfeieLwbJb+1/0VxOLO0aTWPoKs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SCDcRTrqvmlzGgge5uddcu9ALAd728KNwUGBosPcjgS9fGD7YvCviBj6/oQGhc5BY
	 wwOsKeNvxlhCwT8cBRjexTzFDnu1lfM4C2xd8CLYBPTwgPjO+E+J8mZHd8RJON2kE2
	 vjtdExxEbuuNkJF2UrWzaXmxdvEl0tsIqAxA7GRyuR8nIYxvzJOQqA9gZ6CJ0Zrvrk
	 ej9+02BHOeBfHPg64i5h1ZqCTQq1DvqKC7rL96y/mvTv9k/BobWo2sIaXHDCi+nvVh
	 WIMexb2fOJJpwxQwblnXK9NBwTVUVv8pWV0tVTpe70v1WqVNC1skjWq49/98QmXEY9
	 s12jmt3lLRymw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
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
Subject: [PATCH v2 16/25] tpm2-sessions: Drop TPM2_NAME_SIZE
Date: Sun, 20 Dec 2026 04:37:39 +0200
Message-ID: <20261220023749.2382873-17-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220023749.2382873-1-jarkko@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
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
index fb60d7d6ed96..e309cd52c59b 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -94,12 +94,6 @@ struct tpm_chip_seqops {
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
@@ -167,7 +161,7 @@ struct tpm_chip {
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

