Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466201;
	b=xr2FesezaOA5DqrXADGWsJIu533+fgKjLsA1LHSBrjf7MuZC/npB2in7gF585DEj7B0L
	 LhK2JYQM5I+pTlEDVtyocaTDBL8HO9C6mt5eEE16HJcAXfoKEYsKn3+v3ZjsEVcm95vuH
	 eHWU/f9JVlnuP2QWiVM1uMALaVKF2ptOeoXpBoHWY9cVr0cu49EFm54QI/reEOb8XGSaj
	 qM9BduuMVx00/SLnLDgukmIyavjFkGVQTduN4m4UdrO9YZDSkRMJzXfY7jOlMM/tkeHy7
	 zrdxL4IEM/RsWDdG4//7kY4jC7LFVPuLm8fIZLkCcdupNj/IfJhT2p5ej1fm419iDTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466201;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8Wv/z84RiqtaY6jo9+5SI2sENUm9ekQfedmkdE9sqEU=;
	b=oK1AWSRXkz7Ju4VazJ3sU9X8lEX9eyjcpe1InDT/owARtp5iVLxJOJxA+8wzuJWwp4We
	 6EH6Unyu/jQGQKDpBEisKowtT7If9X7XPQ/6oEv+mLmh0A5PtN8qGio/l/RlvAcV/A2K3
	 ujgr8YWReTLuOeGXBe4TTdGsQyvXIeqjd436q8Is7f4bA86rfsgRjocwXYDRMUm7DcUyA
	 GtMU5ixmg4vH2V2l+Da0chHJXUB/6FXVoiQxVLUQr7ygKc4f3nUHLXJm2Mk7B+xjmVXmS
	 4RayWVNO7m+t8J2W57yRsMQKHB75vHtmpo/Z13+g6qUVH27R6ckJz+zjFzasd/pa6IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxuSzeBs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DA925606A326;
	Thu, 17 Dec 2026 00:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxuSzeBs
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C019A1F00936;
	Thu, 17 Dec 2026 00:10:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466201;
	bh=8Wv/z84RiqtaY6jo9+5SI2sENUm9ekQfedmkdE9sqEU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WxuSzeBs2AEhvBKSJBAj4Wh6v1483I5zxN8e4RjRALcxxzO923U0Qnle6IXBKfceo
	 yvthrPBEuqT/AIdazBwd8Hs3fooJ46hbfXULKxFnNaUfmvfwpuRXhw2PPOx+f2d1h9
	 w1CuFD02alrGDYUnJ1/i9CwIzJenpBK+x1hBY+kLdZOL0Jr2P+GtHCL0GvahhUimfs
	 5XKR0RcjuaEeYwZno6Azbfu2whfPSkeCxSABeZQ0sOYgwqYFrE7NG+XkbQOl9A1406
	 7y9L2K26mT5kV3UJxk7cMC/mHSnzqBI6C68G7LWqF5bZPEUMNmNjipFKO4Kzt31OqH
	 FAf5CLi2RnnAw==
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
Subject: [PATCH v4 29/37] KEYS: trusted: Decode TPMKey blobs before taking TPM operations
Date: Thu, 17 Dec 2026 02:07:54 +0200
Message-ID: <20261217000802.3450604-30-jarkko@kernel.org>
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

TPMKey decoding and policy verification do not need the chip. Run both
before tpm_try_get_ops(). Append the private and public areas directly from
the payload to TPM2_Load, avoiding a temporary allocation and copy.

Legacy blobs and TPM2_Create responses start with the same two sized areas.
Parse them with one helper so both use the same bounds checks.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 security/keys/trusted-keys/trusted_tpm2.c     | 203 +++++++-----------
 .../keys/trusted-keys/trusted_tpm2_policy.c   |   4 +-
 2 files changed, 81 insertions(+), 126 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index a68a6439d4cb..b57f14dd75d7 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -22,34 +22,40 @@
 
 static u32 tpm2key_oid[] = { 2, 23, 133, 10, 1, 5 };
 
+static int tpm2_key_parse_blob(struct tpm2_key_context *ctx, const u8 *blob,
+			       u32 len)
+{
+	if (len < 2 * sizeof(u16))
+		return -EINVAL;
+
+	ctx->priv = blob;
+	ctx->priv_len = get_unaligned_be16(blob) + sizeof(u16);
+	if (ctx->priv_len + sizeof(u16) > len)
+		return -E2BIG;
+
+	ctx->pub = blob + ctx->priv_len;
+	ctx->pub_len = get_unaligned_be16(ctx->pub) + sizeof(u16);
+	if (ctx->priv_len + ctx->pub_len > len)
+		return -E2BIG;
+
+	return 0;
+}
+
 static int tpm2_key_encode(struct trusted_key_payload *payload,
 			   struct trusted_key_options *options,
-			   u8 *src, u32 len)
+			   const u8 *src, u32 len)
 {
 	struct trusted_key_tpm *private = options->private;
 	const int SCRATCH_SIZE = PAGE_SIZE;
 	u8 *scratch __free(kfree) = NULL;
+	struct tpm2_key_context ctx;
 	u8 *work, *work1;
 	u8 *end_work;
-	u8 *priv, *pub;
-	u32 priv_len, pub_len;
 	int ret;
 
-	if (len < 4)
-		return -EINVAL;
-
-	priv_len = get_unaligned_be16(src) + 2;
-	if (priv_len + 2 > len)
-		return -EIO;
-
-	priv = src;
-	src += priv_len;
-
-	pub_len = get_unaligned_be16(src) + 2;
-	if (pub_len + priv_len > len)
-		return -EIO;
-
-	pub = src;
+	ret = tpm2_key_parse_blob(&ctx, src, len);
+	if (ret)
+		return ret == -E2BIG ? -EIO : ret;
 
 	scratch = kmalloc(SCRATCH_SIZE, GFP_KERNEL);
 	if (!scratch)
@@ -77,14 +83,14 @@ static int tpm2_key_encode(struct trusted_key_payload *payload,
 	 * Note: For a well behaved TPM, this warning should never
 	 * trigger, so if it does there's something nefarious going on
 	 */
-	if (WARN(work - scratch + pub_len + priv_len + 14 > SCRATCH_SIZE,
+	if (WARN(work - scratch + ctx.pub_len + ctx.priv_len + 14 > SCRATCH_SIZE,
 		 "BUG: scratch buffer is too small")) {
 		return -EINVAL;
 	}
 
 	work = asn1_encode_integer(work, end_work, private->keyhandle);
-	work = asn1_encode_octet_string(work, end_work, pub, pub_len);
-	work = asn1_encode_octet_string(work, end_work, priv, priv_len);
+	work = asn1_encode_octet_string(work, end_work, ctx.pub, ctx.pub_len);
+	work = asn1_encode_octet_string(work, end_work, ctx.priv, ctx.priv_len);
 
 	work1 = payload->blob;
 	work1 = asn1_encode_sequence(work1, work1 + sizeof(payload->blob),
@@ -99,46 +105,50 @@ static int tpm2_key_encode(struct trusted_key_payload *payload,
 }
 
 static int tpm2_key_decode(struct trusted_key_payload *payload,
-			   struct trusted_key_options *options,
-			   u8 **buf, unsigned int *blob_len)
+			   struct trusted_key_tpm *private,
+			   struct tpm2_key_context *ctx)
 {
-	struct trusted_key_tpm *private = options->private;
-	struct tpm2_key_context ctx = {};
-	struct tpm2_policy policy = {};
-	u8 *blob;
-	int ret;
+	const u32 fixed = TPM2_OA_FIXED_TPM | TPM2_OA_FIXED_PARENT;
+	unsigned int len = payload->blob_len;
+	const u8 *blob = payload->blob;
+	u32 attrs;
+	int rc;
 
-	ctx.policy = &policy;
-	ret = asn1_ber_decoder(&tpm2key_decoder, &ctx, payload->blob,
-			       payload->blob_len);
-	if (ret < 0)
-		return ret;
+	if (len < 2 * sizeof(u16))
+		return -EINVAL;
 
-	if (policy.count) {
-		if (private->policyhandle)
+	if (blob[0] == (ASN1_CONS_BIT | ASN1_SEQ)) {
+		rc = asn1_ber_decoder(&tpm2key_decoder, ctx, blob, len);
+		if (rc)
+			return rc;
+		if (ctx->priv_len < sizeof(u16) || ctx->pub_len < sizeof(u16) ||
+		    get_unaligned_be16(ctx->priv) != ctx->priv_len - sizeof(u16) ||
+		    get_unaligned_be16(ctx->pub) != ctx->pub_len - sizeof(u16))
 			return -EINVAL;
-		ret = tpm2_policy_verify(&ctx);
-		if (ret)
-			return ret;
-		return -EOPNOTSUPP;
+		if (ctx->priv_len + ctx->pub_len > len)
+			return -E2BIG;
+		private->keyhandle = ctx->parent;
+	} else {
+		payload->old_format = 1;
+		rc = tpm2_key_parse_blob(ctx, blob, len);
+		if (rc)
+			return rc;
 	}
 
-	if (ctx.priv_len + ctx.pub_len > MAX_BLOB_SIZE)
+	if (!private->keyhandle || ctx->pub_len < 3 * sizeof(u16) + sizeof(u32))
 		return -EINVAL;
 
-	blob = kmalloc(ctx.priv_len + ctx.pub_len, GFP_KERNEL);
-	if (!blob)
-		return -ENOMEM;
-
-	*buf = blob;
-	*blob_len = ctx.priv_len + ctx.pub_len;
-	private->keyhandle = ctx.parent;
-
-	memcpy(blob, ctx.priv, ctx.priv_len);
-	blob += ctx.priv_len;
-
-	memcpy(blob, ctx.pub, ctx.pub_len);
+	attrs = get_unaligned_be32(ctx->pub + 3 * sizeof(u16));
+	payload->migratable = (attrs & fixed) != fixed;
 
+	if (ctx->policy->count) {
+		if (private->policyhandle)
+			return -EINVAL;
+		rc = tpm2_policy_verify(ctx);
+		if (rc)
+			return rc;
+		return -EOPNOTSUPP;
+	}
 	return 0;
 }
 
@@ -376,8 +386,8 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
  * tpm2_load_cmd() - execute a TPM2_Load command
  *
  * @chip: TPM chip to use
- * @payload: the key data in clear and encrypted form
- * @options: authentication values and other options
+ * @private: parent handle and authorization
+ * @ctx: decoded private and public areas in the key payload
  * @blob_handle: returned blob handle
  *
  * Return: 0 on success.
@@ -386,79 +396,21 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
  *        < 0 error from tpm_send.
  */
 static int tpm2_load_cmd(struct tpm_chip *chip,
-			 struct trusted_key_payload *payload,
-			 struct trusted_key_options *options,
-			 u32 *blob_handle)
+			 struct trusted_key_tpm *private,
+			 const struct tpm2_key_context *ctx, u32 *blob_handle)
 {
-	struct trusted_key_tpm *private = options->private;
 	struct tpm_buf *buf = tpm_chip_buf(chip);
-	u8 *decoded_blob __free(kfree) = NULL;
 	u8 parent_name[TPM2_MAX_NAME_SIZE];
-	unsigned int private_len;
-	unsigned int public_len;
-	unsigned int blob_len;
 	u32 primary;
-	u8 *blob, *pub;
-	u32 attrs;
 	int rc;
 
-	rc = tpm2_key_decode(payload, options, &blob, &blob_len);
-	if (rc) {
-		if (rc != -EBADMSG ||
-		    (payload->blob_len &&
-		     payload->blob[0] == (ASN1_CONS_BIT | ASN1_SEQ)))
-			return rc;
-
-		/* old form */
-		blob = payload->blob;
-		blob_len = payload->blob_len;
-		payload->old_format = 1;
-	} else {
-		/* Bind for cleanup: */
-		decoded_blob = blob;
-	}
-
-	/* new format carries keyhandle but old format doesn't */
-	if (!private->keyhandle)
-		return -EINVAL;
-
-	/* must be big enough for at least the two be16 size counts */
-	if (blob_len < 4)
-		return -EINVAL;
-
-	private_len = get_unaligned_be16(blob);
-
-	/* must be big enough for following public_len */
-	if (private_len + 2 + 2 > blob_len)
-		return -E2BIG;
-
-	public_len = get_unaligned_be16(blob + 2 + private_len);
-	if (private_len + 2 + public_len + 2 > blob_len)
-		return -E2BIG;
-
-	if (public_len < 8)
-		return -EINVAL;
-
-	pub = blob + 2 + private_len + 2;
-	/* key attributes are always at offset 4 */
-	attrs = get_unaligned_be32(pub + 4);
-
-	if ((attrs & (TPM2_OA_FIXED_TPM | TPM2_OA_FIXED_PARENT)) ==
-	    (TPM2_OA_FIXED_TPM | TPM2_OA_FIXED_PARENT))
-		payload->migratable = 0;
-	else
-		payload->migratable = 1;
-
-	blob_len = private_len + public_len + 4;
-	if (blob_len > payload->blob_len)
-		return -E2BIG;
-
 	rc = tpm2_prepare_parent(chip, private, TPM2_CC_LOAD, parent_name,
 				 &primary);
 	if (rc)
 		goto out;
 
-	tpm_buf_append(buf, blob, blob_len);
+	tpm_buf_append(buf, ctx->priv, ctx->priv_len);
+	tpm_buf_append(buf, ctx->pub, ctx->pub_len);
 
 	rc = tpm_transmit_cmd(chip, 4, "TPM2_Load");
 	if (!rc)
@@ -580,21 +532,26 @@ int tpm2_unseal_trusted(struct tpm_chip *chip,
 			struct trusted_key_payload *payload,
 			struct trusted_key_options *options)
 {
+	struct trusted_key_tpm *private = options->private;
+	struct tpm2_key_context ctx = {};
+	struct tpm2_policy policy = {};
 	u32 blob_handle;
 	int rc;
 
-	rc = tpm_try_get_ops(chip);
+	ctx.policy = &policy;
+	rc = tpm2_key_decode(payload, private, &ctx);
 	if (rc)
 		return rc;
 
-	rc = tpm2_load_cmd(chip, payload, options, &blob_handle);
+	rc = tpm_try_get_ops(chip);
 	if (rc)
-		goto out;
-
-	rc = tpm2_unseal_cmd(chip, payload, options, blob_handle);
-	tpm2_flush_context(chip, blob_handle);
+		return rc;
 
-out:
+	rc = tpm2_load_cmd(chip, private, &ctx, &blob_handle);
+	if (!rc) {
+		rc = tpm2_unseal_cmd(chip, payload, options, blob_handle);
+		tpm2_flush_context(chip, blob_handle);
+	}
 	tpm_put_ops(chip);
 	return tpm_ret_to_err(rc);
 }
diff --git a/security/keys/trusted-keys/trusted_tpm2_policy.c b/security/keys/trusted-keys/trusted_tpm2_policy.c
index 800e6cd0d878..09951c39a158 100644
--- a/security/keys/trusted-keys/trusted_tpm2_policy.c
+++ b/security/keys/trusted-keys/trusted_tpm2_policy.c
@@ -155,9 +155,7 @@ int tpm2_policy_verify(const struct tpm2_key_context *ctx)
 	unsigned int i;
 	int rc;
 
-	if (ctx->pub_len < auth_policy_offset || ctx->priv_len < sizeof(u16) ||
-	    get_unaligned_be16(ctx->pub) != ctx->pub_len - sizeof(u16) ||
-	    get_unaligned_be16(ctx->priv) != ctx->priv_len - sizeof(u16))
+	if (ctx->pub_len < auth_policy_offset)
 		return -EINVAL;
 
 	policy->hash_alg = get_unaligned_be16(ctx->pub + 2 * sizeof(u16));
-- 
2.47.3

