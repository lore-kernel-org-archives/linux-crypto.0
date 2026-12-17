Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466205;
	b=0a24y71ZihACVvvz4tnwfJ6OxNrYi/M9zySp70mKQ0uzsXwbmERRIoig5QKiftxbL9eF
	 8npKIcORI8f+Gq1aPo7YNwAbU306DkrC50T8QHpEmnwyk/05nGYoNDkJ6Tgon5zlYkTID
	 vG/qJnKAtwXrUAq4rn0Z9/YOOJUi9+jlzI1sczLWT71MggWIANmobs7AFm9ZGGn4v5/Vq
	 QoAAJB64ZUDePbVwSbc2ZtSq/uuZINFhGXsgSrUhI4IuOPolTF8CYunA5MiqKi0xREvbl
	 EjLPnjJNVbuQ7ds/H5TKXxFkrV1stlZ3+WUR7CbHlj4WiGs9ZoJk2pyFK1eaLCpGryg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=S+LH3/omIh6XALclDbKcGnp1HveJwTc/eT1Dzc/L8j4=;
	b=xSq2zYUgZd5FgEHxZZFOIofStfcfJZytrH550F9jH3SCvKj9xQq1pr5zV+zXU0QANPDh
	 SXFHvIZ8UevYd1gMtO+o5ovYKHaqfJOcfiJ3VBi9fR/3226VVe8aBsxJzLgbGFrIfGLic
	 BbmKsGhao6IrI/l5PsdVZpYaddPWLEcVsDgRuAHBSFejgFVval4AvAB2Id4c7gzHuF5iP
	 Sw+pECVnUv77a0yTltL9+x/RX5ujiRfFIiIwzaoK6/Q/OYSQCCtvIpeA+yq93DT7ONJ9Y
	 Q2M6NBVOA+BPbWtsFEZBu6WeIGu3qAUgJziALkipesGmOj/F3QUyOw+9yNqUQcoJ0yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ix2wJoJ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 797AF606A320;
	Thu, 17 Dec 2026 00:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ix2wJoJ4
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9E97D1F01564;
	Thu, 17 Dec 2026 00:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466205;
	bh=S+LH3/omIh6XALclDbKcGnp1HveJwTc/eT1Dzc/L8j4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ix2wJoJ487Yun8aT4GxVIkZI7BMvXU/IDbyS3T7JoOTgCy6wmBjRLnFT1fz+JDIh6
	 nVIUzILLgEQlFvVNGeV35dtjduQ+juY0lJsX4Ilp+p48+uXcHnQvoC30jyXn2aV462
	 RtSOdSGrSZLmGVM+OM2KzhrstmfenTPpzdzn2FN1LYRNTaYEhAWBTMls+vA1hJckYb
	 K0Vvo/a98Ez64kmrrDNAE+mqc4zMy/6RYY12KZq76QVf1+/v+2JdoFDBRbOs8wIAOO
	 waE72eBJ6t6DJ+fcDJdzqy38Uze05gIWyqGqwbbs0v+c4+HCm0CKT8WtMU6oOade/h
	 ZqKB2dqk+wHIQ==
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
Subject: [PATCH v4 30/37] KEYS: trusted: Replay embedded TPMKey policies on unseal
Date: Thu, 17 Dec 2026 02:07:55 +0200
Message-ID: <20261217000802.3450604-31-jarkko@kernel.org>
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

The decoder verifies an embedded policy but cannot use it to authorize
TPM2_Unseal. Replay it in a kernel-owned session and flush the session on
every exit. Marshal PCR and counter/timer arguments as in James Bottomley's
sealed key series.

Save the handle and name from TPM2_Load before reusing the command buffer.
Use the name for the unseal HMAC instead of issuing TPM2_ReadPublic. Use a
separate response encryption session unless the policy requires the
object's authValue.

Reject updates of policy-bearing keys because resealing cannot preserve the
embedded policy.

Link: https://lore.kernel.org/r/20240524130459.21510-1-James.Bottomley@HansenPartnership.com
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 include/keys/trusted-type.h                   |   1 +
 security/keys/trusted-keys/trusted_core.c     |   2 +
 security/keys/trusted-keys/trusted_tpm2.c     | 156 ++++++++++--------
 .../keys/trusted-keys/trusted_tpm2_policy.c   |  30 ++++
 .../keys/trusted-keys/trusted_tpm2_policy.h   |   4 +
 5 files changed, 127 insertions(+), 66 deletions(-)

diff --git a/include/keys/trusted-type.h b/include/keys/trusted-type.h
index 3db61b57cf73..13519b2967af 100644
--- a/include/keys/trusted-type.h
+++ b/include/keys/trusted-type.h
@@ -35,6 +35,7 @@ struct trusted_key_payload {
 	unsigned char old_format;
 	unsigned char key[MAX_KEY_SIZE + 1];
 	unsigned char blob[MAX_BLOB_SIZE];
+	bool has_policy;
 };
 
 struct trusted_key_options {
diff --git a/security/keys/trusted-keys/trusted_core.c b/security/keys/trusted-keys/trusted_core.c
index 27756fc906b9..5603718526db 100644
--- a/security/keys/trusted-keys/trusted_core.c
+++ b/security/keys/trusted-keys/trusted_core.c
@@ -249,6 +249,8 @@ static int trusted_update(struct key *key, struct key_preparsed_payload *prep)
 	if (key_is_negative(key))
 		return -ENOKEY;
 	p = key->payload.data[0];
+	if (p->has_policy)
+		return -EOPNOTSUPP;
 	if (!p->migratable)
 		return -EPERM;
 	if (datalen == 0 || datalen > 32767 || !prep->data)
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index b57f14dd75d7..9924184b8cd7 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -10,6 +10,7 @@
 #include <linux/oid_registry.h>
 #include <linux/string.h>
 #include <linux/err.h>
+#include <linux/tcg_hash.h>
 #include <linux/tpm.h>
 
 #include <keys/trusted-type.h>
@@ -144,10 +145,7 @@ static int tpm2_key_decode(struct trusted_key_payload *payload,
 	if (ctx->policy->count) {
 		if (private->policyhandle)
 			return -EINVAL;
-		rc = tpm2_policy_verify(ctx);
-		if (rc)
-			return rc;
-		return -EOPNOTSUPP;
+		return tpm2_policy_verify(ctx);
 	}
 	return 0;
 }
@@ -387,24 +385,23 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
  *
  * @chip: TPM chip to use
  * @private: parent handle and authorization
- * @ctx: decoded private and public areas in the key payload
- * @blob_handle: returned blob handle
+ * @ctx: decoded key, updated with the loaded handle and name
  *
- * Return: 0 on success.
- *        -E2BIG on wrong payload size.
- *        -EPERM on tpm error status.
- *        < 0 error from tpm_send.
+ * Return: 0 on success or a negative errno.
  */
 static int tpm2_load_cmd(struct tpm_chip *chip,
 			 struct trusted_key_tpm *private,
-			 const struct tpm2_key_context *ctx, u32 *blob_handle)
+			 struct tpm2_key_context *ctx)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
-	u8 parent_name[TPM2_MAX_NAME_SIZE];
+	off_t offset = TPM_HEADER_SIZE;
 	u32 primary;
+	u16 digest_size;
+	u32 param_len;
+	u16 name_alg;
 	int rc;
 
-	rc = tpm2_prepare_parent(chip, private, TPM2_CC_LOAD, parent_name,
+	rc = tpm2_prepare_parent(chip, private, TPM2_CC_LOAD, ctx->name,
 				 &primary);
 	if (rc)
 		goto out;
@@ -412,11 +409,34 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
 	tpm_buf_append(buf, ctx->priv, ctx->priv_len);
 	tpm_buf_append(buf, ctx->pub, ctx->pub_len);
 
-	rc = tpm_transmit_cmd(chip, 4, "TPM2_Load");
-	if (!rc)
-		*blob_handle = be32_to_cpup(
-			(__be32 *)&buf->data[TPM_HEADER_SIZE]);
+	rc = tpm_transmit_cmd(chip, sizeof(ctx->handle), "TPM2_Load");
+	if (rc)
+		goto out;
 
+	if (!tpm_buf_read_u32(buf, &offset, &ctx->handle) ||
+	    tpm2_handle_mso(ctx->handle) != TPM2_MSO_VOLATILE) {
+		rc = -EIO;
+		goto out;
+	}
+
+	if (!IS_ENABLED(CONFIG_TCG_TPM2_HMAC) && !ctx->policy->auth_value)
+		goto out;
+
+	name_alg = get_unaligned_be16(ctx->pub + 2 * sizeof(u16));
+	digest_size = tcg_hash_digestsize(name_alg);
+	if (!digest_size || get_unaligned_be16(buf->data) != TPM2_ST_SESSIONS ||
+	    !tpm_buf_read_u32(buf, &offset, &param_len) ||
+	    !tpm_buf_read_u16(buf, &offset, &ctx->name_size) ||
+	    param_len != sizeof(ctx->name_size) + ctx->name_size ||
+	    ctx->name_size != sizeof(name_alg) + digest_size ||
+	    ctx->name_size > sizeof(ctx->name) ||
+	    offset + ctx->name_size > tpm_buf_length(buf) ||
+	    get_unaligned_be16(buf->data + offset) != name_alg) {
+		tpm2_flush_context(chip, ctx->handle);
+		rc = -EIO;
+		goto out;
+	}
+	memcpy(ctx->name, buf->data + offset, ctx->name_size);
 out:
 	if (primary)
 		tpm2_flush_context(chip, primary);
@@ -429,68 +449,64 @@ static int tpm2_load_cmd(struct tpm_chip *chip,
  *
  * @chip: TPM chip to use
  * @payload: the key data in clear and encrypted form
- * @options: authentication values and other options
- * @blob_handle: blob handle
+ * @private: object authorization and policy handle
+ * @ctx: loaded key and verified TPMKey policy
  *
- * Return: 0 on success
- *         -EPERM on tpm error status
- *         < 0 error from tpm_send
+ * Return: 0 on success or a negative errno.
  */
 static int tpm2_unseal_cmd(struct tpm_chip *chip,
 			   struct trusted_key_payload *payload,
-			   struct trusted_key_options *options,
-			   u32 blob_handle)
+			   struct trusted_key_tpm *private,
+			   struct tpm2_key_context *ctx)
 {
 	unsigned int min_len = payload->old_format ? MIN_KEY_SIZE : 1;
-	struct trusted_key_tpm *private = options->private;
+	const struct tpm2_policy *policy = ctx->policy;
+	u32 policy_handle = private->policyhandle;
 	struct tpm_buf *buf = tpm_chip_buf(chip);
-	u8 blob_name[TPM2_MAX_NAME_SIZE];
-	u16 blob_name_size = 0, data_len;
 	off_t offset = TPM_HEADER_SIZE;
 	u32 param_len;
+	u16 data_len;
 	u8 *data;
 	int rc;
 
-	if (IS_ENABLED(CONFIG_TCG_TPM2_HMAC)) {
-		rc = tpm2_read_public(chip, blob_handle, blob_name);
-		if (rc < 0)
+	if (policy->count) {
+		rc = tpm2_start_policy_session(chip, policy->auth_value,
+					       policy->hash_alg, &policy_handle);
+		if (rc)
 			return rc;
-		blob_name_size = rc;
+		rc = tpm2_policy_run(chip, policy, policy_handle);
+		if (rc)
+			goto out_session;
 	}
 
-	rc = tpm2_start_auth_session(chip);
-	if (rc)
-		return rc;
+	if (!policy->auth_value) {
+		rc = tpm2_start_auth_session(chip);
+		if (rc)
+			goto out_session;
+	}
 
 	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, TPM2_CC_UNSEAL);
-
-	rc = tpm_buf_append_name(chip, blob_handle, blob_name, blob_name_size);
+	rc = tpm_buf_append_name(chip, ctx->handle, ctx->name, ctx->name_size);
 	if (rc)
-		return rc;
+		goto out_session;
+
+	if (policy->auth_value || !policy_handle) {
+		u8 attrs = IS_ENABLED(CONFIG_TCG_TPM2_HMAC) ? TPM2_SA_ENCRYPT : 0;
 
-	if (!private->policyhandle) {
-		tpm_buf_append_hmac_session(chip, TPM2_SA_ENCRYPT,
-					    private->blobauth,
+		tpm_buf_append_hmac_session(chip, attrs, private->blobauth,
 					    private->blobauth_len);
 	} else {
-		/*
-		 * FIXME: The policy session was generated outside the
-		 * kernel so we don't known the nonce and thus can't
-		 * calculate a HMAC on it.  Therefore, the user can
-		 * only really use TPM2_PolicyPassword and we must
-		 * send down the plain text password, which could be
-		 * intercepted.  We can still encrypt the returned
-		 * key, but that's small comfort since the interposer
-		 * could repeat our actions with the exfiltrated
-		 * password.
-		 */
-		tpm_buf_append_u32(buf, 9 + private->blobauth_len);
-		tpm_buf_append_u32(buf, private->policyhandle);
+		/* Only external policy sessions can use PolicyPassword. */
+		unsigned int len = policy->count ? 0 : private->blobauth_len;
+
+		tpm_buf_append_u32(buf, 9 + len);
+		tpm_buf_append_u32(buf, policy_handle);
 		tpm_buf_append_u16(buf, 0);
-		tpm_buf_append_u8(buf, 0);
-		tpm_buf_append_u16(buf, private->blobauth_len);
-		tpm_buf_append(buf, private->blobauth, private->blobauth_len);
+		tpm_buf_append_u8(buf, policy->count ? TPM2_SA_CONTINUE_SESSION : 0);
+		tpm_buf_append_u16(buf, len);
+		tpm_buf_append(buf, private->blobauth, len);
 
+		/* Keep the response encryption key independent of the authValue. */
 		if (tpm2_chip_auth(chip))
 			tpm_buf_append_hmac_session(chip, TPM2_SA_ENCRYPT,
 						    NULL, 0);
@@ -498,15 +514,17 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 
 	rc = tpm_transmit_cmd(chip, 6, "TPM2_Unseal");
 	if (rc)
-		return tpm_ret_to_err(rc);
+		goto out_session;
 
 	if (get_unaligned_be16(buf->data) != TPM2_ST_SESSIONS ||
 	    !tpm_buf_read_u32(buf, &offset, &param_len) ||
 	    !tpm_buf_read_u16(buf, &offset, &data_len) ||
 	    data_len < min_len || data_len > MAX_KEY_SIZE ||
 	    param_len != sizeof(data_len) + data_len ||
-	    offset + data_len > tpm_buf_length(buf))
-		return -EFAULT;
+	    offset + data_len > tpm_buf_length(buf)) {
+		rc = -EFAULT;
+		goto out_session;
+	}
 
 	data = &buf->data[offset];
 	if (payload->old_format) {
@@ -516,7 +534,14 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 	}
 	memcpy(payload->key, data, data_len);
 	payload->key_len = data_len;
-	return 0;
+	payload->has_policy = policy->count != 0;
+
+out_session:
+	if (policy->auth_value)
+		tpm2_end_auth_session(chip);
+	else if (policy->count)
+		tpm2_flush_context(chip, policy_handle);
+	return tpm_ret_to_err(rc);
 }
 
 /**
@@ -526,7 +551,7 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
  * @payload: the key data in clear and encrypted form
  * @options: authentication values and other options
  *
- * Return: Same as with tpm_send.
+ * Return: 0 on success or a negative errno.
  */
 int tpm2_unseal_trusted(struct tpm_chip *chip,
 			struct trusted_key_payload *payload,
@@ -535,7 +560,6 @@ int tpm2_unseal_trusted(struct tpm_chip *chip,
 	struct trusted_key_tpm *private = options->private;
 	struct tpm2_key_context ctx = {};
 	struct tpm2_policy policy = {};
-	u32 blob_handle;
 	int rc;
 
 	ctx.policy = &policy;
@@ -547,11 +571,11 @@ int tpm2_unseal_trusted(struct tpm_chip *chip,
 	if (rc)
 		return rc;
 
-	rc = tpm2_load_cmd(chip, private, &ctx, &blob_handle);
+	rc = tpm2_load_cmd(chip, private, &ctx);
 	if (!rc) {
-		rc = tpm2_unseal_cmd(chip, payload, options, blob_handle);
-		tpm2_flush_context(chip, blob_handle);
+		rc = tpm2_unseal_cmd(chip, payload, private, &ctx);
+		tpm2_flush_context(chip, ctx.handle);
 	}
 	tpm_put_ops(chip);
-	return tpm_ret_to_err(rc);
+	return rc;
 }
diff --git a/security/keys/trusted-keys/trusted_tpm2_policy.c b/security/keys/trusted-keys/trusted_tpm2_policy.c
index 09951c39a158..2e870eab0fc0 100644
--- a/security/keys/trusted-keys/trusted_tpm2_policy.c
+++ b/security/keys/trusted-keys/trusted_tpm2_policy.c
@@ -177,3 +177,33 @@ int tpm2_policy_verify(const struct tpm2_key_context *ctx)
 
 	return 0;
 }
+
+int tpm2_policy_run(struct tpm_chip *chip, const struct tpm2_policy *policy, u32 handle)
+{
+	struct tpm_buf *buf = tpm_chip_buf(chip);
+	unsigned int i;
+	int rc;
+
+	for (i = 0; i < policy->count; i++) {
+		const struct tpm2_policy_cmd *cmd = &policy->cmds[i];
+		u16 len = cmd->len;
+
+		tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, cmd->code);
+		tpm_buf_append_u32(buf, handle);
+		if (cmd->code == TPM2_CC_POLICY_PCR) {
+			u16 size = policy->digest_size;
+
+			len -= size;
+			tpm_buf_append_u16(buf, size);
+			tpm_buf_append(buf, cmd->params + len, size);
+		} else if (cmd->code == TPM2_CC_POLICY_COUNTER_TIMER) {
+			tpm_buf_append_u16(buf, len - 2 * sizeof(u16));
+		}
+		tpm_buf_append(buf, cmd->params, len);
+		rc = tpm_transmit_cmd(chip, 0, "replaying TPMKey policy");
+		if (rc)
+			return rc;
+	}
+
+	return 0;
+}
diff --git a/security/keys/trusted-keys/trusted_tpm2_policy.h b/security/keys/trusted-keys/trusted_tpm2_policy.h
index 55aa811f9260..b5a4939cb568 100644
--- a/security/keys/trusted-keys/trusted_tpm2_policy.h
+++ b/security/keys/trusted-keys/trusted_tpm2_policy.h
@@ -30,6 +30,9 @@ struct tpm2_key_context {
 	u32 parent;
 	u32 pub_len;
 	u32 priv_len;
+	u32 handle;
+	u16 name_size;
+	u8 name[TPM2_MAX_NAME_SIZE];
 	struct tpm2_policy *policy;
 };
 
@@ -57,5 +60,6 @@ static inline int tpm2_key_der_u32(const u8 *v, size_t vlen, u32 *out)
 }
 
 int tpm2_policy_verify(const struct tpm2_key_context *ctx);
+int tpm2_policy_run(struct tpm_chip *chip, const struct tpm2_policy *policy, u32 handle);
 
 #endif /* TRUSTED_TPM2_POLICY_H */
-- 
2.47.3

