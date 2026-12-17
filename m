Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466197;
	b=4JTxQubRuIw0Ph5ULNaHUXVc2ajAk1HSEFw+pFzqZ95jG/GsmuwI/siEZ8v9pTvnhOy/
	 K2kQS7Dvxb1/L6uSlAH7z5q/hiqbSrM7Rv0Q5ErR+Dtfe8hQjpkQYIXqrt+K0F9q8xcSG
	 padGb8AN+AXbsyAeOk/VWXzozAcekHMjTRC7j4sicOilOsg7H0p0XOjF12nVhOwlbGRg5
	 ZaoCT4GWmqf2T13S7PlgVmtpj8qSD6XCB1KQqy98kYFfXnonyXhxzoqjdABdnaUjpb5ag
	 S1w1GFiAJkk+Y5kb58Wqib3TWptq9FBiTgjHoPaDEyqt8W4tf1qh1YtyHtyZS8YdZIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466197;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=byKhxUkpcjmyzwJcE4Tz4QhqphK4DB52pGjwS7yDpaQ=;
	b=TiE+ldoVQs/PiEeh4zclmw9wdkcpkoBV37kEgMYDhL+v0txVtNVl9mJR+A9zn3NO9gjX
	 crVxJrrD7CkbnE46Rm9Q8Hu9D2uiTwWR5gcitrCvPs2XpNTzqHZ+WLjUceKAR7bYbtplo
	 LKJXE+Y0U/xl8AAP2HvZHSADRX62eELyLsTVB7kXgl7FCWE1K5DkfEy8lnn1QiCZ2qB15
	 QmymN1bhx+1RHQDYuveHvQGdN5fheEPvuqbnZbsOQ6mL97QvzWkWIKLu97QjMi7l21OeD
	 LEjRzpowB5AcIExlHvG8wJWYU6wAiySTblwLMYuOPSGE3nPBKaccIEazPjeJs1d042g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ktif2qmE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id ADAF1606A337;
	Thu, 17 Dec 2026 00:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ktif2qmE
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D93811F01564;
	Thu, 17 Dec 2026 00:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466197;
	bh=byKhxUkpcjmyzwJcE4Tz4QhqphK4DB52pGjwS7yDpaQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ktif2qmEsFM06fRqULpef9MRA44OmjNqa0UCx6X/UinoJiofjh2mbDlPIHl98r3BR
	 S38miMcvmTczTDViestc1aHQURj8TxeJ7gs4FvaXQ4jD+OTFplsI3u5IpnTHv0PNE7
	 s91oiMi/u7Qe8enzeWB6x8KE6F8rC93QpPsLE0G2bw2ziiTziAosxWNCaQ3Qg3vHTj
	 qw879T02hqnLkCk3c/PRglY5cMjauFf8be7ODJcQKQE6AgyR6o+BZcJBBzJ0F9rNv8
	 Lu9auuAOkmKz1YXlnJGqNtc6rFTM4js1ZWtvDA8r9D5u53T5mlNo77OvGvktz3GHeI
	 /v4UR+FwluyWA==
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
Subject: [PATCH v4 28/37] KEYS: trusted: Verify embedded TPMKey policies
Date: Thu, 17 Dec 2026 02:07:53 +0200
Message-ID: <20261217000802.3450604-29-jarkko@kernel.org>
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

A TPMKey can carry policy commands alongside the sealed object. Validate
the operands and compare the computed digest with the public area using the
object's name algorithm. Leave authPolicy unsupported for now.

Follow James Bottomley's PCR and counter/timer encoding and the TPMKey
decoder in tpm2-library. Hash the PCR selection followed by the digest
without a size prefix. Track the effective locality separately from the
byte hashed into the policy.

Record PolicyAuthValue for HMAC authorization during replay. Reject
PolicyPassword in embedded policies. Route patches mentioning TPMKey to
the trusted key maintainers.

Link: https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-4.1
Link: https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-4.3.1
Link: https://lore.kernel.org/r/77858cf00a24057d0162c69af4a79308fb739ea8.camel@HansenPartnership.com
Link: https://lore.kernel.org/r/20240524130459.21510-4-James.Bottomley@HansenPartnership.com
Link: https://lore.kernel.org/r/20240524130459.21510-6-James.Bottomley@HansenPartnership.com
Link: https://github.com/puavo-org/tpm2-library/tree/main/crates/tpmkey
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 MAINTAINERS                                   |   1 +
 include/linux/tpm_command.h                   |   5 +
 security/keys/trusted-keys/Makefile           |   3 +-
 security/keys/trusted-keys/tpm2key.asn1       |  16 +-
 security/keys/trusted-keys/trusted_tpm2.c     |  64 ++-----
 .../keys/trusted-keys/trusted_tpm2_policy.c   | 181 ++++++++++++++++++
 .../keys/trusted-keys/trusted_tpm2_policy.h   |  61 ++++++
 7 files changed, 268 insertions(+), 63 deletions(-)
 create mode 100644 security/keys/trusted-keys/trusted_tpm2_policy.c
 create mode 100644 security/keys/trusted-keys/trusted_tpm2_policy.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 0f9839802ae1..e0acbdfc9ae1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15034,6 +15034,7 @@ F:	Documentation/security/keys/trusted-encrypted.rst
 F:	include/keys/trusted-type.h
 F:	include/keys/trusted_tpm.h
 F:	security/keys/trusted-keys/
+K:	\bTPMKey\b
 
 KEYS-TRUSTED-CAAM
 M:	Ahmad Fatoum <a.fatoum@pengutronix.de>
diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index 2b49c24ff56d..3e77db911064 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -225,12 +225,17 @@ enum tpm2_command_codes {
 	TPM2_CC_CONTEXT_LOAD		= 0x0161,
 	TPM2_CC_CONTEXT_SAVE		= 0x0162,
 	TPM2_CC_FLUSH_CONTEXT		= 0x0165,
+	TPM2_CC_POLICY_AUTH_VALUE	= 0x016B,
+	TPM2_CC_POLICY_COMMAND_CODE	= 0x016C,
+	TPM2_CC_POLICY_COUNTER_TIMER	= 0x016D,
+	TPM2_CC_POLICY_LOCALITY		= 0x016F,
 	TPM2_CC_READ_PUBLIC		= 0x0173,
 	TPM2_CC_START_AUTH_SESS		= 0x0176,
 	TPM2_CC_VERIFY_SIGNATURE	= 0x0177,
 	TPM2_CC_GET_CAPABILITY		= 0x017A,
 	TPM2_CC_GET_RANDOM		= 0x017B,
 	TPM2_CC_PCR_READ		= 0x017E,
+	TPM2_CC_POLICY_PCR		= 0x017F,
 	TPM2_CC_PCR_EXTEND		= 0x0182,
 	TPM2_CC_EVENT_SEQUENCE_COMPLETE	= 0x0185,
 	TPM2_CC_HASH_SEQUENCE_START	= 0x0186,
diff --git a/security/keys/trusted-keys/Makefile b/security/keys/trusted-keys/Makefile
index 5fc053a21dad..0ba45c42422d 100644
--- a/security/keys/trusted-keys/Makefile
+++ b/security/keys/trusted-keys/Makefile
@@ -7,8 +7,9 @@ obj-$(CONFIG_TRUSTED_KEYS) += trusted.o
 trusted-y += trusted_core.o
 trusted-$(CONFIG_TRUSTED_KEYS_TPM) += trusted_tpm1.o
 
-$(obj)/trusted_tpm2.o: $(obj)/tpm2key.asn1.h
+$(obj)/trusted_tpm2.o $(obj)/trusted_tpm2_policy.o: $(obj)/tpm2key.asn1.h
 trusted-$(CONFIG_TRUSTED_KEYS_TPM) += trusted_tpm2.o
+trusted-$(CONFIG_TRUSTED_KEYS_TPM) += trusted_tpm2_policy.o
 trusted-$(CONFIG_TRUSTED_KEYS_TPM) += tpm2key.asn1.o
 
 trusted-$(CONFIG_TRUSTED_KEYS_TEE) += trusted_tee.o
diff --git a/security/keys/trusted-keys/tpm2key.asn1 b/security/keys/trusted-keys/tpm2key.asn1
index dc3c37340326..6b3df7b6e318 100644
--- a/security/keys/trusted-keys/tpm2key.asn1
+++ b/security/keys/trusted-keys/tpm2key.asn1
@@ -17,19 +17,13 @@ TPMKey ::= SEQUENCE {
 
 -- A one-member CHOICE lets the decoder accept empty sequences.
 TPMPolicySequence ::= SEQUENCE OF CHOICE {
-	policy	TPMPolicy ({tpm2_key_policy})
+	policy	TPMPolicy
 	}
 
 TPMPolicy ::= SEQUENCE {
-	commandCode	[0] EXPLICIT INTEGER,
-	commandPolicy	[1] EXPLICIT OCTET STRING
+	commandCode	[0] EXPLICIT INTEGER ({tpm2_key_policy_code}),
+	commandPolicy	[1] EXPLICIT OCTET STRING ({tpm2_key_policy_params})
 	}
 
-TPMAuthPolicySequence ::= SEQUENCE OF CHOICE {
-	authPolicy	TPMAuthPolicy ({tpm2_key_auth_policy})
-	}
-
-TPMAuthPolicy ::= SEQUENCE {
-	name		[0] EXPLICIT UTF8String OPTIONAL,
-	policy		[1] EXPLICIT TPMPolicySequence
-	}
+--- Reject authPolicy without invoking the policy command actions.
+TPMAuthPolicySequence ::= SEQUENCE OF ANY ({tpm2_key_auth_policy})
diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index b1ae2b2be956..a68a6439d4cb 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -18,6 +18,7 @@
 #include <linux/unaligned.h>
 
 #include "tpm2key.asn1.h"
+#include "trusted_tpm2_policy.h"
 
 static u32 tpm2key_oid[] = { 2, 23, 133, 10, 1, 5 };
 
@@ -97,33 +98,30 @@ static int tpm2_key_encode(struct trusted_key_payload *payload,
 	return work1 - payload->blob;
 }
 
-struct tpm2_key_context {
-	u32 parent;
-	const u8 *pub;
-	u32 pub_len;
-	const u8 *priv;
-	u32 priv_len;
-	bool has_policy;
-};
-
 static int tpm2_key_decode(struct trusted_key_payload *payload,
 			   struct trusted_key_options *options,
 			   u8 **buf, unsigned int *blob_len)
 {
 	struct trusted_key_tpm *private = options->private;
-	int ret;
-	struct tpm2_key_context ctx;
+	struct tpm2_key_context ctx = {};
+	struct tpm2_policy policy = {};
 	u8 *blob;
+	int ret;
 
-	memset(&ctx, 0, sizeof(ctx));
-
+	ctx.policy = &policy;
 	ret = asn1_ber_decoder(&tpm2key_decoder, &ctx, payload->blob,
 			       payload->blob_len);
 	if (ret < 0)
 		return ret;
 
-	if (ctx.has_policy)
+	if (policy.count) {
+		if (private->policyhandle)
+			return -EINVAL;
+		ret = tpm2_policy_verify(&ctx);
+		if (ret)
+			return ret;
 		return -EOPNOTSUPP;
+	}
 
 	if (ctx.priv_len + ctx.pub_len > MAX_BLOB_SIZE)
 		return -EINVAL;
@@ -144,16 +142,6 @@ static int tpm2_key_decode(struct trusted_key_payload *payload,
 	return 0;
 }
 
-int tpm2_key_policy(void *context, size_t hdrlen,
-		    unsigned char tag,
-		    const void *value, size_t vlen)
-{
-	struct tpm2_key_context *ctx = context;
-
-	ctx->has_policy = true;
-	return 0;
-}
-
 int tpm2_key_secret(void *context, size_t hdrlen,
 		    unsigned char tag,
 		    const void *value, size_t vlen)
@@ -161,13 +149,6 @@ int tpm2_key_secret(void *context, size_t hdrlen,
 	return -EOPNOTSUPP;
 }
 
-int tpm2_key_auth_policy(void *context, size_t hdrlen,
-			 unsigned char tag,
-			 const void *value, size_t vlen)
-{
-	return -EOPNOTSUPP;
-}
-
 int tpm2_key_rsa_parent(void *context, size_t hdrlen,
 			unsigned char tag,
 			const void *value, size_t vlen)
@@ -187,27 +168,8 @@ int tpm2_key_parent(void *context, size_t hdrlen,
 		  const void *value, size_t vlen)
 {
 	struct tpm2_key_context *ctx = context;
-	const u8 *v = value;
-	size_t i;
 
-	if (!vlen || (v[0] & 0x80))
-		return -EBADMSG;
-	if (vlen > 1 && !v[0]) {
-		if (!(v[1] & 0x80))
-			return -EBADMSG;
-		v++;
-		vlen--;
-	}
-	if (vlen > sizeof(u32))
-		return -EBADMSG;
-
-	ctx->parent = 0;
-	for (i = 0; i < vlen; i++) {
-		ctx->parent <<= 8;
-		ctx->parent |= v[i];
-	}
-
-	return 0;
+	return tpm2_key_der_u32(value, vlen, &ctx->parent);
 }
 
 int tpm2_key_type(void *context, size_t hdrlen,
diff --git a/security/keys/trusted-keys/trusted_tpm2_policy.c b/security/keys/trusted-keys/trusted_tpm2_policy.c
new file mode 100644
index 000000000000..800e6cd0d878
--- /dev/null
+++ b/security/keys/trusted-keys/trusted_tpm2_policy.c
@@ -0,0 +1,181 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2019 James.Bottomley@HansenPartnership.com
+ * Copyright (C) 2026 Opinsys Oy
+ */
+
+#include <crypto/utils.h>
+#include <keys/trusted-type.h>
+#include <keys/trusted_tpm.h>
+#include <linux/tcg_hash.h>
+#include <linux/unaligned.h>
+
+#include "tpm2key.asn1.h"
+#include "trusted_tpm2_policy.h"
+
+#define TPM2_MAX_POLICY_PCR_BANKS	16
+#define TPM2_MAX_POLICY_PCR_SELECT	4
+
+int tpm2_key_policy_code(void *context, size_t hdrlen, unsigned char tag,
+			 const void *value, size_t vlen)
+{
+	struct tpm2_key_context *ctx = context;
+	struct tpm2_policy *policy;
+
+	policy = ctx->policy;
+	if (policy->count >= ARRAY_SIZE(policy->cmds))
+		return -E2BIG;
+
+	return tpm2_key_der_u32(value, vlen, &policy->cmds[policy->count].code);
+}
+
+int tpm2_key_policy_params(void *context, size_t hdrlen, unsigned char tag,
+			   const void *value, size_t vlen)
+{
+	struct tpm2_key_context *ctx = context;
+	struct tpm2_policy_cmd *cmd;
+	struct tpm2_policy *policy;
+
+	policy = ctx->policy;
+	/* The preceding commandCode action caps the number of entries. */
+	if (vlen > MAX_BLOB_SIZE)
+		return -E2BIG;
+	cmd = &policy->cmds[policy->count];
+	cmd->params = value;
+	cmd->len = vlen;
+	policy->count++;
+	return 0;
+}
+
+int tpm2_key_auth_policy(void *context, size_t hdrlen,
+			 unsigned char tag,
+			 const void *value, size_t vlen)
+{
+	return -EOPNOTSUPP;
+}
+
+static int tpm2_policy_parse_pcr(const struct tpm2_policy_cmd *cmd, u16 digest_size)
+{
+	const u8 *params = cmd->params;
+	size_t offset = sizeof(u32);
+	size_t len = cmd->len;
+	u32 count;
+	u8 size;
+
+	if (len < digest_size + sizeof(u32))
+		return -EINVAL;
+
+	len -= digest_size;
+	count = get_unaligned_be32(params);
+	if (!count || count > TPM2_MAX_POLICY_PCR_BANKS)
+		return -EINVAL;
+
+	while (count--) {
+		if (len - offset < sizeof(u16) + sizeof(u8))
+			return -EINVAL;
+		offset += sizeof(u16);
+		size = params[offset++];
+		if (size > TPM2_MAX_POLICY_PCR_SELECT || size > len - offset)
+			return -EINVAL;
+		offset += size;
+	}
+
+	return offset == len ? 0 : -EINVAL;
+}
+
+static int tpm2_policy_step(struct tpm2_policy *policy, const struct tpm2_policy_cmd *cmd,
+			    u8 *digest)
+{
+	__be32 code = cpu_to_be32(cmd->code);
+	const u8 *params = cmd->params;
+	u16 size = policy->digest_size;
+	u8 args[TPM2_MAX_DIGEST_SIZE];
+	u16 alg = policy->hash_alg;
+	union tcg_hash_ctx hash;
+	u16 len = cmd->len;
+	int rc;
+
+	switch (cmd->code) {
+	case TPM2_CC_POLICY_PCR:
+		rc = tpm2_policy_parse_pcr(cmd, size);
+		if (rc)
+			return rc;
+		break;
+	case TPM2_CC_POLICY_COMMAND_CODE:
+		if (len != sizeof(u32))
+			return -EINVAL;
+		break;
+	case TPM2_CC_POLICY_LOCALITY:
+		if (len != sizeof(u8) || !*params)
+			return -EINVAL;
+		/* Intersect ordinary masks, but hash the input locality. */
+		if (!policy->locality)
+			policy->locality = *params;
+		else if (policy->locality < 32 && *params < 32)
+			policy->locality &= *params;
+		else if (policy->locality != *params)
+			return -EINVAL;
+		if (!policy->locality)
+			return -EINVAL;
+		break;
+	case TPM2_CC_POLICY_COUNTER_TIMER:
+		/* operandB || offset || operation, without the TPM2B size. */
+		if (len < 2 * sizeof(u16) || len - 2 * sizeof(u16) > sizeof(args))
+			return -EINVAL;
+		tcg_hash_init(alg, &hash);
+		tcg_hash_update(alg, &hash, params, len);
+		tcg_hash_final(alg, &hash, args);
+		params = args;
+		len = size;
+		break;
+	case TPM2_CC_POLICY_AUTH_VALUE:
+		if (len)
+			return -EINVAL;
+		policy->auth_value = true;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	tcg_hash_init(alg, &hash);
+	tcg_hash_update(alg, &hash, digest, size);
+	tcg_hash_update(alg, &hash, &code, sizeof(code));
+	if (len)
+		tcg_hash_update(alg, &hash, params, len);
+	tcg_hash_final(alg, &hash, digest);
+	return 0;
+}
+
+int tpm2_policy_verify(const struct tpm2_key_context *ctx)
+{
+	/* TPM2B size, type, nameAlg, objectAttributes, authPolicy size. */
+	const size_t auth_policy_offset = 4 * sizeof(u16) + sizeof(u32);
+	struct tpm2_policy *policy = ctx->policy;
+	u8 digest[TPM2_MAX_DIGEST_SIZE] = {};
+	unsigned int i;
+	int rc;
+
+	if (ctx->pub_len < auth_policy_offset || ctx->priv_len < sizeof(u16) ||
+	    get_unaligned_be16(ctx->pub) != ctx->pub_len - sizeof(u16) ||
+	    get_unaligned_be16(ctx->priv) != ctx->priv_len - sizeof(u16))
+		return -EINVAL;
+
+	policy->hash_alg = get_unaligned_be16(ctx->pub + 2 * sizeof(u16));
+	policy->digest_size = tcg_hash_digestsize(policy->hash_alg);
+	if (!policy->digest_size)
+		return -EOPNOTSUPP;
+	if (get_unaligned_be16(ctx->pub + auth_policy_offset - sizeof(u16)) !=
+	    policy->digest_size || ctx->pub_len < auth_policy_offset + policy->digest_size)
+		return -EINVAL;
+
+	for (i = 0; i < policy->count; i++) {
+		rc = tpm2_policy_step(policy, &policy->cmds[i], digest);
+		if (rc)
+			return rc;
+	}
+
+	if (crypto_memneq(digest, ctx->pub + auth_policy_offset, policy->digest_size))
+		return -EINVAL;
+
+	return 0;
+}
diff --git a/security/keys/trusted-keys/trusted_tpm2_policy.h b/security/keys/trusted-keys/trusted_tpm2_policy.h
new file mode 100644
index 000000000000..55aa811f9260
--- /dev/null
+++ b/security/keys/trusted-keys/trusted_tpm2_policy.h
@@ -0,0 +1,61 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Copyright (C) 2026 Opinsys Oy */
+
+#ifndef TRUSTED_TPM2_POLICY_H
+#define TRUSTED_TPM2_POLICY_H
+
+#include <linux/errno.h>
+#include <linux/tpm.h>
+
+#define TPM2_MAX_POLICY_COMMANDS	8
+
+struct tpm2_policy_cmd {
+	u32 code;
+	u16 len;
+	const u8 *params;
+};
+
+struct tpm2_policy {
+	unsigned int count;
+	u16 hash_alg;
+	u16 digest_size;
+	u8 locality;
+	bool auth_value;
+	struct tpm2_policy_cmd cmds[TPM2_MAX_POLICY_COMMANDS];
+};
+
+struct tpm2_key_context {
+	const u8 *pub;
+	const u8 *priv;
+	u32 parent;
+	u32 pub_len;
+	u32 priv_len;
+	struct tpm2_policy *policy;
+};
+
+static inline int tpm2_key_der_u32(const u8 *v, size_t vlen, u32 *out)
+{
+	u32 val = 0;
+	size_t i;
+
+	if (!vlen || (v[0] & 0x80))
+		return -EBADMSG;
+	if (vlen > 1 && !v[0]) {
+		if (!(v[1] & 0x80))
+			return -EBADMSG;
+		v++;
+		vlen--;
+	}
+	if (vlen > sizeof(val))
+		return -EBADMSG;
+
+	for (i = 0; i < vlen; i++)
+		val = (val << 8) | v[i];
+
+	*out = val;
+	return 0;
+}
+
+int tpm2_policy_verify(const struct tpm2_key_context *ctx);
+
+#endif /* TRUSTED_TPM2_POLICY_H */
-- 
2.47.3

