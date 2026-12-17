Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466194;
	b=Glzj/AoiMAbUu+LquSsPEVySA/WewFg5vSdMSI+wOYYlNLYFYWsrpP2/YWR9iBp//DVE
	 LcbjNNMNOWa8bIgoHWo+MeN5budg9h/cpXr4wainJqShA5UUQ7frGza4pivJVIi8pXMEk
	 cMmuTr0FoQoCysVtfzIJ3qlXubNYCO0hvw2MK4DhyTJmnS/M0KCQaBMLe+Vzfa096fskc
	 L9NkUw+LbP1CLbJucBDZHcLKtDmqq2x7QfCwdmujnp5d7cM6bGhsQ/Ty7L0/+V+0Zloc0
	 Po4ZpP2PukQoDA2Au98IW3CcgO37RSao+26JQzB1pXIlnKnlEM5Q1m4eLaG47fCRW2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466194;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yfR9Q6kB5NTrnaENPNIQVNyu4SeaVYXQ+ziHhMIxcQA=;
	b=gEjVZzlAUtPcrP0eFvJ25i11p3wIhM7jwKg6p28LUkR+Kjaf8B7or3llZjRCkVqZl8C0
	 H0oOcGvUFV876yiwDWooO4cBGSYx6FdaO0Rmw6BrGNRLjN4epR+Yoy/pKafu3kDNoAF8E
	 43ufLCbkmgvpnJdf6dIsMb8PdJcJaIJEICyDbLZpBruX392GUvEeTe5hbvUk4ejMMugBQ
	 7ZphkxZLxDS+qa7D03+GerKcT0F4ZI0ROMo9/S8TrWNDCjcK3Vdv3lY+A41NyS3H6oStU
	 pvJR+xomm9YWFG/2MDaFCrF3fK4PjJWJrZW+UKDl6sCDFSnaMfFASR7Rgzcia+7LOoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+GuhsiG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EB52260A2617;
	Thu, 17 Dec 2026 00:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+GuhsiG
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 19DE11F01564;
	Thu, 17 Dec 2026 00:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466193;
	bh=yfR9Q6kB5NTrnaENPNIQVNyu4SeaVYXQ+ziHhMIxcQA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a+GuhsiGAXa60QxysHAaLjjU3qYfkdQI4CVkgKC9wf9+pNTMvMzpu9wsQDRJ5i7kk
	 gxLViPkPuEh6sEZ/4VtV2FNgmoO/pjLuqeOxWAjZk3hjr64LYK2uRIqYg7GVJJRKwt
	 OoX3ZWxOeClcZek2uHNy2AZdXHkyJuOXIK/qdXqTlvf3W7Bqol5JVrUorwFlwNWT11
	 NUcG2r1rjMlHqv3BQ5yaAnPSpYyJlNPlXJEzILa27vB26RNz6Gr1n0kKiql2CEDrFf
	 g4qOvhWyMg3ffpsMvRN5RUiysX+MTAVQ7M+QoyejoSsZp0BlawWE8TWVfJTuUrE6+7
	 13g6ySE/npZDw==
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
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH v4 27/37] KEYS: trusted: Resolve TPMKey hierarchy parents
Date: Thu, 17 Dec 2026 02:07:52 +0200
Message-ID: <20261217000802.3450604-28-jarkko@kernel.org>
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

A TPMKey can name a hierarchy instead of a loaded parent. Create the H-2
primary for owner, endorsement and platform handles and flush it after use.
Start the session first so the primary can reuse the salt key's slot.

Failed hierarchy authorization can lock out all users. Require
CAP_SYS_ADMIN and empty authorization for both the hierarchy and its
primary.

Adapt parent resolution from https://github.com/puavo-org/tpm2-library.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 include/linux/tpm_command.h               |   3 +
 security/keys/trusted-keys/trusted_tpm2.c | 110 ++++++++++++++--------
 2 files changed, 75 insertions(+), 38 deletions(-)

diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index 296fd10a5794..2b49c24ff56d 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -261,8 +261,11 @@ enum tpm2_cc_attrs {
 };
 
 enum tpm2_permanent_handles {
+	TPM2_RH_OWNER		= 0x40000001,
 	TPM2_RH_NULL		= 0x40000007,
 	TPM2_RS_PW		= 0x40000009,
+	TPM2_RH_ENDORSEMENT	= 0x4000000B,
+	TPM2_RH_PLATFORM	= 0x4000000C,
 };
 
 /* Most Significant Octet for key types  */
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 7ccfe6865908..b1ae2b2be956 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/asn1_encoder.h>
+#include <linux/capability.h>
 #include <linux/oid_registry.h>
 #include <linux/string.h>
 #include <linux/err.h>
@@ -251,6 +252,64 @@ int tpm2_key_priv(void *context, size_t hdrlen,
 	return 0;
 }
 
+/**
+ * tpm2_prepare_parent() - Initialize a Create or Load command
+ * @chip:	TPM chip to use
+ * @private:	parent handle and authorization
+ * @cmd:	command code
+ * @name:	scratch space for the parent name
+ * @primary:	temporary primary to flush even on error, or zero
+ *
+ * Return: 0 on success or -errno on failure.
+ */
+static int tpm2_prepare_parent(struct tpm_chip *chip,
+			       struct trusted_key_tpm *private,
+			       enum tpm2_command_codes cmd, u8 *name,
+			       u32 *primary)
+{
+	struct tpm_buf *buf = tpm_chip_buf(chip);
+	u8 attrs = cmd == TPM2_CC_CREATE ? TPM2_SA_DECRYPT : 0;
+	u32 parent = private->keyhandle;
+	u16 name_size = 0;
+	int rc;
+
+	*primary = 0;
+	if (tpm2_handle_mso(parent) == TPM2_MSO_PERMANENT) {
+		if (parent != TPM2_RH_OWNER && parent != TPM2_RH_ENDORSEMENT &&
+		    parent != TPM2_RH_PLATFORM)
+			return -EINVAL;
+		if (memchr_inv(private->keyauth, 0, sizeof(private->keyauth)))
+			return -EINVAL;
+		/* Failed hierarchy authorization can lock out the entire TPM. */
+		if (!capable(CAP_SYS_ADMIN))
+			return -EPERM;
+
+		/* CreatePrimary starts the session before taking a slot. */
+		rc = tpm2_create_primary(chip, parent, primary, name);
+		if (rc)
+			return tpm_ret_to_err(rc);
+		parent = *primary;
+		name_size = TPM2_NULL_NAME_SIZE;
+	} else if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC)) {
+		rc = tpm2_read_public(chip, parent, name);
+		if (rc < 0)
+			return rc;
+		name_size = rc;
+		rc = tpm2_start_auth_session(chip);
+		if (rc)
+			return tpm_ret_to_err(rc);
+	}
+
+	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, cmd);
+	rc = tpm_buf_append_name(chip, parent, name, name_size);
+	if (rc)
+		return rc;
+
+	tpm_buf_append_hmac_session(chip, attrs, private->keyauth,
+				    *primary ? 0 : TPM_DIGEST_SIZE);
+	return 0;
+}
+
 /**
  * tpm2_seal_trusted() - seal the payload of a trusted key
  *
@@ -268,7 +327,7 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	u8 parent_name[TPM2_MAX_NAME_SIZE];
 	off_t offset = TPM_HEADER_SIZE;
-	u16 parent_name_size = 0;
+	u32 primary;
 	int blob_len = 0;
 	u32 flags;
 	u32 size;
@@ -286,26 +345,11 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	if (rc)
 		return rc;
 
-	if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC)) {
-		rc = tpm2_read_public(chip, private->keyhandle, parent_name);
-		if (rc < 0)
-			goto out_put;
-		parent_name_size = rc;
-	}
-
-	rc = tpm2_start_auth_session(chip);
-	if (rc)
-		goto out_put;
-
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, TPM2_CC_CREATE);
-
-	rc = tpm_buf_append_name(chip, private->keyhandle, parent_name, parent_name_size);
+	rc = tpm2_prepare_parent(chip, private, TPM2_CC_CREATE, parent_name,
+				 &primary);
 	if (rc)
 		goto out;
 
-	tpm_buf_append_hmac_session(chip, TPM2_SA_DECRYPT,
-				    private->keyauth, TPM_DIGEST_SIZE);
-
 	/* sensitive */
 	tpm_buf_append_u16(buf, 2 * sizeof(u16) + private->blobauth_len + payload->key_len);
 	tpm_buf_append_u16(buf, private->blobauth_len);
@@ -360,7 +404,8 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	if (!rc)
 		payload->blob_len = blob_len;
 
-out_put:
+	if (primary)
+		tpm2_flush_context(chip, primary);
 	tpm_put_ops(chip);
 	return tpm_ret_to_err(rc);
 }
@@ -387,10 +432,10 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	u8 *decoded_blob __free(kfree) = NULL;
 	u8 parent_name[TPM2_MAX_NAME_SIZE];
-	u16 parent_name_size = 0;
 	unsigned int private_len;
 	unsigned int public_len;
 	unsigned int blob_len;
+	u32 primary;
 	u8 *blob, *pub;
 	u32 attrs;
 	int rc;
@@ -446,25 +491,10 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	if (blob_len > payload->blob_len)
 		return -E2BIG;
 
-	if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC)) {
-		rc = tpm2_read_public(chip, private->keyhandle, parent_name);
-		if (rc < 0)
-			return rc;
-		parent_name_size = rc;
-	}
-
-	rc = tpm2_start_auth_session(chip);
-	if (rc)
-		return rc;
-
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, TPM2_CC_LOAD);
-
-	rc = tpm_buf_append_name(chip, private->keyhandle, parent_name, parent_name_size);
+	rc = tpm2_prepare_parent(chip, private, TPM2_CC_LOAD, parent_name,
+				 &primary);
 	if (rc)
-		return rc;
-
-	tpm_buf_append_hmac_session(chip, 0, private->keyauth,
-				    TPM_DIGEST_SIZE);
+		goto out;
 
 	tpm_buf_append(buf, blob, blob_len);
 
@@ -473,6 +503,10 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 		*blob_handle = be32_to_cpup(
 			(__be32 *)&buf->data[TPM_HEADER_SIZE]);
 
+out:
+	if (primary)
+		tpm2_flush_context(chip, primary);
+
 	return tpm_ret_to_err(rc);
 }
 
-- 
2.47.3

