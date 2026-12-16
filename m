Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454986;
	b=QKNNyv5bD6hE/aWtNv+b4epAeSbqQBMM20FpkDKzDVHTnXzHM+aDDdyYwK8WGZBu0mQB
	 vwupO86SGL8AA9ZYS3DCXU2Z0w7qVObjuRGKa/RvkPlnpMNvWjifuCNgXy87yv4V38jyX
	 UNzijCFtDuL36PHaZk91tI3JgAmmfhF7+1crlt3Tga8w99IMCkDbReChQVGPdUE03lSVV
	 MrKk5OjYrKJ9aYz1W37m2d6+WHwsJQ4n39v/RGFXTOyftoiKOh6P5MiPbLvcGrI/VeniJ
	 wxKlgRsxAXQexq6b0lCeN1zGgk86oHxr5dlKE8rgZ4oSynZWFBqQlx1C7XKxrjHWLkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454986;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8SmPPUOlcltrOvPCrKDNcbJX1L3eFOt229H/X5YfauI=;
	b=BrntaVSx8FCWyiMnkKSN0zLqEVYA1JgAbWXXH5AaK/YKTIS9ziclnCBMFqnEziFNJTxv
	 OQoCzDRWkAFw0sv5isz9coiRoSO6ro+CWx4gSviJxf7WL0K2E2sONnp+VwKjK/3wiiFRY
	 INkbtsNcHKBqAbiTTLNM6QS9cJpggydqavNQ3nIC9kAKSgC7UPI7qQovGthM/qdk44tda
	 w4kvhOBfFffUfG92AUezWORPx39qr+LKHPQSsxivis+gPYIo/s+R2dqZE46+tQ+5TThgE
	 HwvPjPG7RCWdDLDKhmZiNvrhoWrt1PaShOT8LYhjfpDSVa7e2CYkJhAqDw35E9H/sZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rjt73ADu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B7DE6607031B;
	Wed, 16 Dec 2026 21:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rjt73ADu
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0737D1F00936;
	Wed, 16 Dec 2026 21:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454986;
	bh=8SmPPUOlcltrOvPCrKDNcbJX1L3eFOt229H/X5YfauI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rjt73ADu4CTpryZRI6YPT5ht3aJotQBMx6FxAM9nBkAfF3miglDcGW/cO2EsFL/AC
	 aun6YH4Oaiz5TMitWNrdhLL/3mHYAYM4y4wwzlOcUWP+DbaOd6W4SGfXVj5CLnEF6P
	 AUZVsGwV4cKvbeQbpnHSsDoE3eLVRPGdr9wYqi6HmUK9gd7Qxor8OYdVHUuCR2DFC+
	 8RqxNRXcS/fhk8eacpBiZtKyG57rglOh1BZpj7ok6fp7AXn0geAjs0gzhq3oC324D0
	 dslmxQZBIIgXvcAAjIOtKVWGMZTHwbAoS/MG2j3UUN5vesuQ5LLRkhsqrLmf86VFnD
	 8a5qTV+9CQ8uA==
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
Subject: [PATCH v3 28/37] KEYS: trusted: Verify embedded TPMKey policies
Date: Wed, 16 Dec 2026 23:01:02 +0200
Message-ID: <20261216210111.2704474-29-jarkko@kernel.org>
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

A TPMKey can carry policy commands alongside the sealed object. Validate
the operands and compare the computed digest with the public area using the
object's name algorithm. Leave authPolicy unsupported for now.

Follow James Bottomley's PCR and counter/timer encoding and the TPMKey
decoder in tpm2-library. Also accept the sized PCR digest from tpm2sh
1.2.7. Track the effective locality separately from the byte hashed into
the policy.

Record PolicyAuthValue for HMAC authorization during replay. Reject
PolicyPassword in embedded policies. Route patches mentioning TPMKey to
the trusted key maintainers.

Link: https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-4.1
Link: https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-4.3.1
Link: https://lore.kernel.org/r/77858cf00a24057d0162c69af4a79308fb739ea8.camel@HansenPartnership.com
Link: https://lore.kernel.org/r/20240524130459.21510-4-James.Bottomley@HansenPartnership.com
Link: https://lore.kernel.org/r/20240524130459.21510-6-James.Bottomley@HansenPartnership.com
Link: https://github.com/jarkkojs/tpm2-library/tree/main/crates/tpmkey
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 MAINTAINERS                                   |   1 +
 include/linux/tpm_command.h                   |   5 +
 security/keys/trusted-keys/Makefile           |   3 +-
 security/keys/trusted-keys/tpm2key.asn1       |  14 +-
 security/keys/trusted-keys/trusted_tpm2.c     |  64 ++----
 .../keys/trusted-keys/trusted_tpm2_policy.c   | 202 ++++++++++++++++++
 .../keys/trusted-keys/trusted_tpm2_policy.h   |  62 ++++++
 7 files changed, 290 insertions(+), 61 deletions(-)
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
index d15dfcf593a5..060915ff466d 100644
--- a/security/keys/trusted-keys/tpm2key.asn1
+++ b/security/keys/trusted-keys/tpm2key.asn1
@@ -15,16 +15,12 @@ TPMKey ::= SEQUENCE {
 	privkey		OCTET STRING ({tpm2_key_priv})
 	}
 
-TPMPolicySequence ::= SEQUENCE OF TPMPolicy ({tpm2_key_policy})
+TPMPolicySequence ::= SEQUENCE OF TPMPolicy
 
 TPMPolicy ::= SEQUENCE {
-	commandCode	[0] EXPLICIT INTEGER,
-	commandPolicy	[1] EXPLICIT OCTET STRING
+	commandCode	[0] EXPLICIT INTEGER ({tpm2_key_policy_code}),
+	commandPolicy	[1] EXPLICIT OCTET STRING ({tpm2_key_policy_params})
 	}
 
-TPMAuthPolicySequence ::= SEQUENCE OF TPMAuthPolicy ({tpm2_key_auth_policy})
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
index 000000000000..8ff75c6436a3
--- /dev/null
+++ b/security/keys/trusted-keys/trusted_tpm2_policy.c
@@ -0,0 +1,202 @@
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
+static int tpm2_policy_parse_pcr(struct tpm2_policy_cmd *cmd, u16 digest_size)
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
+	/* tpm2sh 1.2.7 uses TPM wire order instead of policy hash order. */
+	cmd->digest_first = get_unaligned_be16(params) == digest_size;
+	if (cmd->digest_first) {
+		if (len < sizeof(u16) + sizeof(u32))
+			return -EINVAL;
+		params += sizeof(u16) + digest_size;
+		len -= sizeof(u16);
+	}
+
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
+	if (offset != len)
+		return -EINVAL;
+
+	cmd->params = params;
+	cmd->len = len;
+	return 0;
+}
+
+static const u8 *tpm2_policy_pcr_digest(const struct tpm2_policy_cmd *cmd, u16 size)
+{
+	return cmd->digest_first ? cmd->params - size : cmd->params + cmd->len;
+}
+
+static int tpm2_policy_step(struct tpm2_policy *policy, struct tpm2_policy_cmd *cmd, u8 *digest)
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
+		params = cmd->params;
+		len = cmd->len;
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
+	if (cmd->code == TPM2_CC_POLICY_PCR)
+		tcg_hash_update(alg, &hash, tpm2_policy_pcr_digest(cmd, size), size);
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
index 000000000000..e4f3e2389374
--- /dev/null
+++ b/security/keys/trusted-keys/trusted_tpm2_policy.h
@@ -0,0 +1,62 @@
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
+	bool digest_first;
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

