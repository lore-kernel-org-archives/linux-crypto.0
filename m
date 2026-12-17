Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551591;
	b=4Dtbxtq5klf612W34yh9Mm4eZQPxy/ru9BwJcF/YIN1g7NjtL0tjqf9GkbFF/4GOPoh+
	 0xrQuJpQiGEJNjD8nVbmy+t7ZPI+l/ARDnYRV9+JQxHquqqhZUBOub0dwhg/MyZozTQ0w
	 CxwoRegSudms6i0lEncoQYnklBDiuDIpcYpkhdg3g2PlqXf85dCk/jTgXpfFDK/S9Kn0A
	 TqsPmwtxgDEBOUvyHddyRYwlXLFErs9SzFw4sP2uANXVZdqvEohSo53r+CH6qPY70b+7Y
	 DViK2lZqNKMhvMDHKStGaQdpr+BzylCdjXjIKoW+vieJ0BOBHm2SSY5dZv9wPeRS6Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Y33a81TLbbPDwBAiJxrO5YfJrD1E7NSbTOYGt4xFgHc=;
	b=ccmbL6RGeVXfyLC91QTag+3VC0JEfup7Fzpya7/TH7MfB6b569SwFiDeJy5G3iqYSvO8
	 YU1ufI3fOg4iAAmv282jEH3iJECFK45FJuOax6zG7D59Kuum08XeTRDIM2MWXDDAMjWbo
	 LlznwvL+KyRNQbXvbd1fSp3BY2zu1Vr1u+uhQHQL+B1+cPnTVSlzksmUQR1HLajhsDbKd
	 a0NEsiBN72FKJbexrXMKeAQ8nW9QA4+JN/x9ZGDrpoJCqeGMBVNd87UP4xH3lOSIZMhmC
	 0Rdt1Olpe8e3QMVhyj03qRNDvBF4zGpqTbC/9xslF+tjeXZnU6nnGzpniXpN4cyCaIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUoSziYX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id AF2BC606A331;
	Thu, 17 Dec 2026 23:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUoSziYX
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A17411F000DA;
	Thu, 17 Dec 2026 23:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551591;
	bh=Y33a81TLbbPDwBAiJxrO5YfJrD1E7NSbTOYGt4xFgHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fUoSziYXkAUw2RCrg1qt2tjVK3ddMky3g+dNKrt84Di2oaVZyPAqKdIxMJvifg234
	 f10S3Kzf9ATnDc5vdJjf0kwAKG8pkIoSqUWLr7+oBwMCVabe3g1xwqtZEvElql9QpD
	 p1Dm00j80lGfSUKWGt5E2tHcH9aVySiOpjRxqVViy1wNGawfdFuR/xflUxMSB6k/M2
	 pQ48NTA63bvV95q4+nv1LVq+9+w4aZcs0des5hAKaMB8BcffY3tWsiNO9icVx2xOxw
	 ASuPLm32w+uNPCpO5vhkXZWswOaKcYXonZWwtcZWdhkiky0Hrai7TkgsGCzZFNrwOm
	 w80Trhg3GrJJw==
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
Subject: [PATCH v5 30/38] KEYS: trusted: Decode TPMKey blobs before taking TPM operations
Date: Fri, 18 Dec 2026 01:50:58 +0200
Message-ID: <20261217235106.2732079-31-jarkko@kernel.org>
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

Decoding and policy verification do not use the TPM. Run them before
tpm_try_get_ops() and append the private and public areas directly from
the payload to TPM2_Load. Share the parser for the same pair of sized
areas in legacy blobs and TPM2_Create replies.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 security/keys/trusted-keys/trusted_tpm2.c     | 203 +++++++-----------
 .../keys/trusted-keys/trusted_tpm2_policy.c   |   4 +-
 2 files changed, 81 insertions(+), 126 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index ce13dbd6419f..f9e81a0e73e4 100644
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
 
@@ -374,8 +384,8 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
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
@@ -384,77 +394,19 @@ int tpm2_seal_trusted(struct tpm_chip *chip,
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
 	rc = tpm2_prepare_parent(chip, private, TPM2_CC_LOAD, &primary);
 	if (rc)
 		goto out;
 
-	tpm_buf_append(buf, blob, blob_len);
+	tpm_buf_append(buf, ctx->priv, ctx->priv_len);
+	tpm_buf_append(buf, ctx->pub, ctx->pub_len);
 
 	rc = tpm_transmit_cmd(chip, 4, "TPM2_Load");
 	if (!rc)
@@ -576,21 +528,26 @@ int tpm2_unseal_trusted(struct tpm_chip *chip,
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

