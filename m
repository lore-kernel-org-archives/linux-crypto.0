Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454983;
	b=pd5hfN/va5ZK8plH9SUqQTD1I7amWiLkPFF1/ycHqQoGniQ9moO2gQsitvdU9C0braWd
	 uLOpFhwyzAuMJugHVtBU3F105CMqFk/3UqQbH6mn7Mc2LFATiyfqsvOQ3Ap+xbjhmu1dx
	 /v8GpI7izWnzc0wj9UZl92k+cUnrOzwzZ39P4CIsZcfXR4ILSe7+DMwTLvaJLyEPxwsDP
	 xmzy0c6CJrkCcFKbqFkAswqOPOu304fWZVIwwsuRGqLVJo+Ha5px6zM8vmq8O3CILmbqA
	 u815huWHkLBxvpGKGFvc9uY2/cvFhurt789ct+KvikFZIaSoQYJWmb+i++TvoKbCOAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454983;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pil0wJHyxg3XQdJ+uoSHuUfoFagcgTc+NMi2TgHc8+c=;
	b=BzD0NdNk8Mj0NO4Y4oWaobPcuorjmpggI/RZ9BBbqcRe3CXBk9ddSU8HMtYn018WVWLj
	 xGTH9f0E/KvvVzwu2rHmkkNGiteDkjANaExj6dPoInZpiNBvJkh4pVTmF0aSKiA25j435
	 b0DbjKK2q4x7YiJAo+Pn+83Yksil3qXPzfy8Ck4o3RSKJqFTFGFjVGN9Y5UATTIgwCxlp
	 lo+fVuvSe8qHJ+GzqCByudYCMDHYunoBTVwhpFIT7QiLjHo9KWwqKnBxg1G5K1tKZeE0p
	 JLkfSpP39lQNyXssusf5Hozemsc3JoOjCQDSGymGP1ccEi63ZVz6hEKMrXWcOAWiyWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FozQDqzy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 45E7F606A33F;
	Wed, 16 Dec 2026 21:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FozQDqzy
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 44E011F00936;
	Wed, 16 Dec 2026 21:03:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454982;
	bh=pil0wJHyxg3XQdJ+uoSHuUfoFagcgTc+NMi2TgHc8+c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FozQDqzytTATjno0rQ1P/93ENAbfva3cpIWe53b5JKmbPlKB64y6MhAEQ2SJkrASj
	 RIaJG+xq7xrU3ATLrtJf1dIiXQrRSC4PaRBNDQoxFdbA+C92WyJ4LgximBUdwUOwVh
	 vfiwjjlCIvcqbFfRtT7fvTPhLXJ5Q8Z3qzlNbCAIlv8f6EAZN9+nJDRzoje8vqVujt
	 ijzKGyyk4C2AYsDJCvNfTSAgAd3mYNVUfVryGClOfxOf6mUg9Xi6CSaPS4B79eytXs
	 CNOsrmX+ERDwBpWj3Mf7q3VdpntDs4wS6MzHqHywJfSz27HHEnnCyCL3G5HN9PwdtR
	 CgBcgDujiLCYw==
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
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH v3 27/37] KEYS: trusted: Resolve TPMKey hierarchy parents
Date: Wed, 16 Dec 2026 23:01:01 +0200
Message-ID: <20261216210111.2704474-28-jarkko@kernel.org>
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

A TPMKey can name a hierarchy instead of a loaded parent. Create the H-2
primary for owner, endorsement and platform handles and flush it after use.
Start the session first so the primary can reuse the salt key's slot.

Failed hierarchy authorization can lock out all users. Require
CAP_SYS_ADMIN and empty authorization for both the hierarchy and its
primary.

Adapt parent resolution from github.com/jarkkojs/tpm2-library.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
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

