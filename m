Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551572;
	b=LToWZU7mJi6HxR+No4LT9bXcjMMa3ux9UoieC9238kQRuEPX9PegC1LabRWKPLgH86aZ
	 6SDKCmKVy/h1LttZtTjtnyjiTQLMOHRfCB5QLksoHM4riHEuiu76jiekN5zlSdmdz5Yg/
	 jPO4lOG5gzXdk5HTrDbJXMapT8aR8Twt7cxmnxcHANHxfweAqVURMW1JtKfAN7tL6VaHQ
	 TWCooOI0DGaqcOVEoQaFXRmejbvJnioJwAMQ8MVBOc+Xwfk9xP7jMw0tp1U35fxqt+Hv7
	 jQwCIiCgkLQZCpnP7qtUvu1JSMgxSCj4aNbnA9Qnk4kQr8Crq91Y1/2OxwBLBfjaVUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551572;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=k/umubIsH757JURLQRvGXX5LOjTXLPMPY9z1telL6ho=;
	b=NL254J6IWCau3A9lV6ye8jeAaruUlh/Pb63Ga+KPcxXu93Qlp1LfalOvqVB7B+WC33HN
	 KWUo0rrCrmL4V6695Q+ls0eep14c9Xi1kOzMGYmYl/9290dXPCQJhaMEJGOZlVif/Xadd
	 8z4OQ+wS65XAzB4WbZBSbYx/rYl+25oNTBn3TsYSI4oLKciEs0+r2NBGl1xTg9uCudRnp
	 7OcfC4A/cfZwojzavkFqMsvPHnP4NtyrB7jQbbGjufqYlEm389ShZ6kQ4V+TvDkdRWS9r
	 eJYnfbcZfYUW7FoHwypMA3Z1Hj5ik3n0w6AHq3SzQLEzYj/297ruhnyJx7lMyt7KZNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZF16CSEY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7AA42606A336;
	Thu, 17 Dec 2026 23:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZF16CSEY
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4C8F71F000DE;
	Thu, 17 Dec 2026 23:52:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551572;
	bh=k/umubIsH757JURLQRvGXX5LOjTXLPMPY9z1telL6ho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZF16CSEYecZIFyAKB8N0+oxU26J5E6r1L+RfkKqQFq1i+xuS85IK9etz1cpFJZ878
	 FFKky8G0ZO2z8ZLY7atbVaSu9ypaQH2yMSQGz/WQk7hXL7HgSn7HBl6CgcPiNZ/cMS
	 X2w8xl8uTmRmvYlVvr0aDTUQNEsB2mEXeHHp+nVGjooOerCOpUOI8/mLY32EXNVAl6
	 DrrnD0thXv58Jx3amUxVk8ceFvAE4tCnm7OekRLwNvzKq0Ww71/mTixdSyXRa84CIr
	 mMk4Jf+dnWEz/Uu3wrXMg+KwwzNNTat9DUHMbriE3Qrww77McnRVZ5lUD8uiee/LfS
	 0Q64QOcVUWEvA==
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
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>,
	Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v5 25/38] KEYS: trusted: Resolve TPMKey hierarchy parents
Date: Fri, 18 Dec 2026 01:50:53 +0200
Message-ID: <20261217235106.2732079-26-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217235106.2732079-1-jarkko@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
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

A TPMKey parent can be a hierarchy, not just a loaded key. For example,
seal under the owner hierarchy without provisioning a persistent parent:

  keyctl add trusted volume 'new 32 keyhandle=40000001' @s

Adapt parent resolution from https://github.com/puavo-org/tpm2-library.
Create the H-2 primary after session setup and flush it after use. Require
CAP_SYS_ADMIN and empty authorization to avoid hierarchy lockout.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 include/linux/tpm_command.h               |   3 +
 security/keys/trusted-keys/trusted_tpm2.c | 111 ++++++++++++++--------
 2 files changed, 73 insertions(+), 41 deletions(-)

diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index ba6fc24d16df..6bf567ff76e9 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -263,8 +263,11 @@ enum tpm2_cc_attrs {
 #define TPM2_CC_MASK (BIT(TPM2_CC_ATTR_VENDOR) | GENMASK(15, 0))
 
 enum tpm2_permanent_handles {
+	TPM2_RH_OWNER		= 0x40000001,
 	TPM2_RH_NULL		= 0x40000007,
 	TPM2_RS_PW		= 0x40000009,
+	TPM2_RH_ENDORSEMENT	= 0x4000000B,
+	TPM2_RH_PLATFORM	= 0x4000000C,
 };
 
 /* Most Significant Octet for key types  */
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 8a92cbf4e252..7aa5c0ae48ba 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/asn1_encoder.h>
+#include <linux/capability.h>
 #include <linux/oid_registry.h>
 #include <linux/string.h>
 #include <linux/err.h>
@@ -198,6 +199,63 @@ int tpm2_key_priv(void *context, size_t hdrlen,
 	return 0;
 }
 
+/**
+ * tpm2_prepare_parent() - Initialize a Create or Load command
+ * @chip:	TPM chip to use
+ * @private:	parent handle and authorization
+ * @cmd:	command code
+ * @primary:	temporary primary to flush even on error, or zero
+ *
+ * Return: 0 on success or a negative error code.
+ */
+static int tpm2_prepare_parent(struct tpm_chip *chip,
+			       const struct trusted_key_tpm *private,
+			       enum tpm2_command_codes cmd, u32 *primary)
+{
+	struct tpm_buf *buf = tpm_chip_buf(chip);
+	u8 attrs = cmd == TPM2_CC_CREATE ? TPM2_SA_DECRYPT : 0;
+	u8 name[TPM2_MAX_NAME_SIZE];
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
+	tpm_buf_init(buf, TPM2_ST_SESSIONS, cmd);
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
@@ -205,7 +263,7 @@ int tpm2_key_priv(void *context, size_t hdrlen,
  * @payload: the key data in clear and encrypted form
  * @options: authentication values and other options
  *
- * Return: < 0 on error and 0 on success.
+ * Return: 0 on success or a negative error code.
  */
 int tpm2_seal_trusted(struct tpm_chip *chip,
 		      struct trusted_key_payload *payload,
@@ -213,9 +271,8 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 {
 	struct trusted_key_tpm *private = options->private;
 	struct tpm_buf *buf = tpm_chip_buf(chip);
-	u8 parent_name[TPM2_MAX_NAME_SIZE];
 	off_t offset = TPM_HEADER_SIZE;
-	u16 parent_name_size = 0;
+	u32 primary;
 	int blob_len = 0;
 	u32 flags;
 	u32 size;
@@ -234,26 +291,10 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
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
-	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_CREATE);
-
-	rc = tpm_buf_append_name(chip, private->keyhandle, parent_name, parent_name_size);
+	rc = tpm2_prepare_parent(chip, private, TPM2_CC_CREATE, &primary);
 	if (rc)
 		goto out;
 
-	tpm_buf_append_hmac_session(chip, TPM2_SA_DECRYPT,
-				    private->keyauth, TPM_DIGEST_SIZE);
-
 	/* sensitive */
 	tpm_buf_append_u16(buf, 2 * sizeof(u16) + private->blobauth_len + payload->key_len);
 	tpm_buf_append_u16(buf, private->blobauth_len);
@@ -308,7 +349,8 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
 	if (!rc)
 		payload->blob_len = blob_len;
 
-out_put:
+	if (primary)
+		tpm2_flush_context(chip, primary);
 	tpm_put_ops(chip);
 	return tpm_ret_to_err(rc);
 }
@@ -334,11 +376,10 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	struct trusted_key_tpm *private = options->private;
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	u8 *decoded_blob __free(kfree) = NULL;
-	u8 parent_name[TPM2_MAX_NAME_SIZE];
-	u16 parent_name_size = 0;
 	unsigned int private_len;
 	unsigned int public_len;
 	unsigned int blob_len;
+	u32 primary;
 	u8 *blob, *pub;
 	u32 attrs;
 	int rc;
@@ -389,25 +430,9 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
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
-	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_LOAD);
-
-	rc = tpm_buf_append_name(chip, private->keyhandle, parent_name, parent_name_size);
+	rc = tpm2_prepare_parent(chip, private, TPM2_CC_LOAD, &primary);
 	if (rc)
-		return rc;
-
-	tpm_buf_append_hmac_session(chip, 0, private->keyauth,
-				    TPM_DIGEST_SIZE);
+		goto out;
 
 	tpm_buf_append(buf, blob, blob_len);
 
@@ -416,6 +441,10 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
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

