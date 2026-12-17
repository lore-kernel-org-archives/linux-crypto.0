Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466213;
	b=d476lZfa9Ahgf7UTHM6Bv3E3ZZ+urkUlqAzn+bo6i049xqfXu4nIHWb5T2Ke+/Ireekd
	 t2HbZJ6O0VWIvnjiwd/q8KKHSmUQGGdlAyxwnm4MrvzMK4xz2n1SZJDyM7YQia7RX089K
	 t4egCTk1oz4oarsS+4V40dn3QxTQO7PdgFlYmbEXWpjGNNli/uQ0SU9AQ7XN4D2GW6XyJ
	 eH/KAVzN6YdfoTIOJNgsOfuVJm0cD3y1675hxwEdPm3DdAkVxERhh9P/WzaUsFCSRvr9z
	 mVHP+jeYXmd6QO9LPVLZ27D3kfRap62gBSSqrD69uSypLDEqHAmhHS1DIe1nb6YO3vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466213;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1sGEMZvT78InJVAu3ZXRypyDvbDyPrdah9efQ/2tcGk=;
	b=PH0NQaIY3/g1Vy0pSJls10wmLznrRExhGsSyKKL2ZFNqjtf58/yNav48g1eXuvaMtx4f
	 VzV2ys+TyOaV4sY/97NP/IZGWjgjhpZPFHi+ivjVv3PRfWMj98gqsome3N1rajtjiyxO7
	 HFGyEWILlNyrZ6HNJ1lFHK9OH6VHnLgHWeVEGTGeIFXLnZ2ZZr+ZBfRXDam8z9+LOTMiG
	 8gXlwwA+h21TNo40RfjPRQtItMHL9YeB2HvygEChx1TcuH4SYAbt3wd+yu+p8QEzsS/bU
	 ANbGw+9ojMlhThq1jCjjwsOuy+PcXS5P/yRwZ4+dinxjySDgrEbD1lezG39InRwt4gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJD7aSV2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4306A606A339;
	Thu, 17 Dec 2026 00:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJD7aSV2
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6C25D1F00936;
	Thu, 17 Dec 2026 00:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466213;
	bh=1sGEMZvT78InJVAu3ZXRypyDvbDyPrdah9efQ/2tcGk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OJD7aSV2T1r6Nl2bXuWM9dH9a/F+zN+vjUg8YjLzBA6KxyKgc4RK3eyE3q4nWZQhw
	 xsufTUK/Gn7aCXLQW/FgApuX7sFhz/DIXTNVexEzsWPpkmvM1aMD2Z7/D5kVFuvj8J
	 4Zqkp9f4CKUKRpYxRlqvbQqYTdvALnSebBnM0mjRvUQEdLcRrmBVK0sHO51uP0xagy
	 mq8UmnYEVDnzfnIRWqzNwygzWTPE2o4Fqt47ndVC1o/zik7yk7dQqDK8yWml7+DI2r
	 FtiEDKAMRRP6oxSQrAMM2fX7Ag9fn5jF4thwS+ELvdZxJtkrxLSthZdwdvE+56TX+P
	 mFFzrgJmFhYsg==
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
Subject: [PATCH v4 32/37] KEYS: trusted: Support TPMKey PolicyOR branches
Date: Thu, 17 Dec 2026 02:07:57 +0200
Message-ID: <20261217000802.3450604-33-jarkko@kernel.org>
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

A machine may boot either a normal image or a recovery image. Bind the key
to both PCR states at sealing time:

  policy:        PolicyOR (normal digest, recovery digest)
  authPolicy[0]: PolicyPCR (normal image)
  authPolicy[1]: PolicyPCR (recovery image)

Check each branch against its digest before taking the TPM. Try branches in
order, restarting the session only on assertion mismatch. On success, send
PolicyOR and run the remaining commands in the main policy.

Link: https://lore.kernel.org/r/f93c6958f38149d82a46a205e94842cd69209dac.camel@HansenPartnership.com/
Link: https://github.com/puavo-org/tpm2-library/tree/main/crates/policy-language
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 include/linux/tpm_command.h                   |   4 +
 security/keys/trusted-keys/tpm2key.asn1       |  12 +-
 .../keys/trusted-keys/trusted_tpm2_policy.c   | 189 +++++++++++++++---
 .../keys/trusted-keys/trusted_tpm2_policy.h   |   2 +
 4 files changed, 178 insertions(+), 29 deletions(-)

diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index 3e77db911064..0528a6e3bf92 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -195,11 +195,13 @@ enum tpm2_structures {
 enum tpm2_return_codes {
 	TPM2_RC_SUCCESS		= 0x0000,
 	TPM2_RC_HASH		= 0x0083, /* RC_FMT1 */
+	TPM2_RC_VALUE		= 0x0084,
 	TPM2_RC_HANDLE		= 0x008B,
 	TPM2_RC_INTEGRITY	= 0x009F,
 	TPM2_RC_INITIALIZE	= 0x0100, /* RC_VER1 */
 	TPM2_RC_FAILURE		= 0x0101,
 	TPM2_RC_DISABLED	= 0x0120,
+	TPM2_RC_POLICY		= 0x0126,
 	TPM2_RC_UPGRADE		= 0x012D,
 	TPM2_RC_COMMAND_CODE	= 0x0143,
 	TPM2_RC_TESTING		= 0x090A, /* RC_WARN */
@@ -229,6 +231,7 @@ enum tpm2_command_codes {
 	TPM2_CC_POLICY_COMMAND_CODE	= 0x016C,
 	TPM2_CC_POLICY_COUNTER_TIMER	= 0x016D,
 	TPM2_CC_POLICY_LOCALITY		= 0x016F,
+	TPM2_CC_POLICY_OR		= 0x0171,
 	TPM2_CC_READ_PUBLIC		= 0x0173,
 	TPM2_CC_START_AUTH_SESS		= 0x0176,
 	TPM2_CC_VERIFY_SIGNATURE	= 0x0177,
@@ -236,6 +239,7 @@ enum tpm2_command_codes {
 	TPM2_CC_GET_RANDOM		= 0x017B,
 	TPM2_CC_PCR_READ		= 0x017E,
 	TPM2_CC_POLICY_PCR		= 0x017F,
+	TPM2_CC_POLICY_RESTART		= 0x0180,
 	TPM2_CC_PCR_EXTEND		= 0x0182,
 	TPM2_CC_EVENT_SEQUENCE_COMPLETE	= 0x0185,
 	TPM2_CC_HASH_SEQUENCE_START	= 0x0186,
diff --git a/security/keys/trusted-keys/tpm2key.asn1 b/security/keys/trusted-keys/tpm2key.asn1
index 6b3df7b6e318..f025966b4843 100644
--- a/security/keys/trusted-keys/tpm2key.asn1
+++ b/security/keys/trusted-keys/tpm2key.asn1
@@ -5,7 +5,7 @@
 TPMKey ::= SEQUENCE {
 	type		OBJECT IDENTIFIER ({tpm2_key_type}),
 	emptyAuth	[0] EXPLICIT BOOLEAN OPTIONAL,
-	policy		[1] EXPLICIT TPMPolicySequence OPTIONAL,
+	policy		[1] EXPLICIT TPMPolicySequence OPTIONAL ({tpm2_key_policy_end}),
 	secret		[2] EXPLICIT OCTET STRING OPTIONAL ({tpm2_key_secret}),
 	authPolicy	[3] EXPLICIT TPMAuthPolicySequence OPTIONAL,
 	description	[4] EXPLICIT UTF8String OPTIONAL,
@@ -25,5 +25,11 @@ TPMPolicy ::= SEQUENCE {
 	commandPolicy	[1] EXPLICIT OCTET STRING ({tpm2_key_policy_params})
 	}
 
---- Reject authPolicy without invoking the policy command actions.
-TPMAuthPolicySequence ::= SEQUENCE OF ANY ({tpm2_key_auth_policy})
+TPMAuthPolicySequence ::= SEQUENCE OF CHOICE {
+	authPolicy	TPMAuthPolicy ({tpm2_key_auth_policy})
+	}
+
+TPMAuthPolicy ::= SEQUENCE {
+	name		[0] EXPLICIT UTF8String OPTIONAL,
+	policy		[1] EXPLICIT TPMPolicySequence
+	}
diff --git a/security/keys/trusted-keys/trusted_tpm2_policy.c b/security/keys/trusted-keys/trusted_tpm2_policy.c
index 68f76466e63b..143ad6215f19 100644
--- a/security/keys/trusted-keys/trusted_tpm2_policy.c
+++ b/security/keys/trusted-keys/trusted_tpm2_policy.c
@@ -13,6 +13,7 @@
 #include "tpm2key.asn1.h"
 #include "trusted_tpm2_policy.h"
 
+#define TPM2_MAX_POLICY_BRANCHES	8
 #define TPM2_MAX_POLICY_PCR_BANKS	16
 #define TPM2_MAX_POLICY_PCR_SELECT	4
 
@@ -60,11 +61,27 @@ int tpm2_key_policy_params(void *context, size_t hdrlen, unsigned char tag,
 	return 0;
 }
 
-int tpm2_key_auth_policy(void *context, size_t hdrlen,
-			 unsigned char tag,
+int tpm2_key_policy_end(void *context, size_t hdrlen, unsigned char tag,
+			const void *value, size_t vlen)
+{
+	struct tpm2_key_context *ctx = context;
+
+	if (ctx->policy)
+		ctx->policy->end[0] = ctx->policy->count;
+	return 0;
+}
+
+int tpm2_key_auth_policy(void *context, size_t hdrlen, unsigned char tag,
 			 const void *value, size_t vlen)
 {
-	return -EOPNOTSUPP;
+	struct tpm2_key_context *ctx = context;
+	struct tpm2_policy *policy;
+
+	policy = ctx->policy;
+	if (!policy || !policy->end[0] || policy->end[policy->nr_paths] == policy->count)
+		return -EINVAL;
+	policy->end[++policy->nr_paths] = policy->count;
+	return 0;
 }
 
 static int tpm2_policy_parse_pcr(const struct tpm2_policy_cmd *cmd, u16 digest_size)
@@ -96,10 +113,21 @@ static int tpm2_policy_parse_pcr(const struct tpm2_policy_cmd *cmd, u16 digest_s
 	return offset == len ? 0 : -EINVAL;
 }
 
+static void tpm2_policy_hash_start(const struct tpm2_policy *policy,
+				   union tcg_hash_ctx *hash,
+				   const u8 *digest, u32 command)
+{
+	__be32 code = cpu_to_be32(command);
+	u16 alg = policy->hash_alg;
+
+	tcg_hash_init(alg, hash);
+	tcg_hash_update(alg, hash, digest, policy->digest_size);
+	tcg_hash_update(alg, hash, &code, sizeof(code));
+}
+
 static int tpm2_policy_step(struct tpm2_policy *policy, const struct tpm2_policy_cmd *cmd,
 			    u8 *digest)
 {
-	__be32 code = cpu_to_be32(cmd->code);
 	const u8 *params = cmd->params;
 	u16 size = policy->digest_size;
 	u8 args[TPM2_MAX_DIGEST_SIZE];
@@ -150,22 +178,72 @@ static int tpm2_policy_step(struct tpm2_policy *policy, const struct tpm2_policy
 		return -EOPNOTSUPP;
 	}
 
-	tcg_hash_init(alg, &hash);
-	tcg_hash_update(alg, &hash, digest, size);
-	tcg_hash_update(alg, &hash, &code, sizeof(code));
+	tpm2_policy_hash_start(policy, &hash, digest, cmd->code);
 	if (len)
 		tcg_hash_update(alg, &hash, params, len);
 	tcg_hash_final(alg, &hash, digest);
 	return 0;
 }
 
+static int tpm2_policy_path(struct tpm2_policy *policy, unsigned int start,
+			    unsigned int end, u8 *digest)
+{
+	unsigned int i;
+	int rc;
+
+	memset(digest, 0, policy->digest_size);
+	for (i = start; i < end; i++) {
+		struct tpm2_policy_cmd *cmd = &policy->cmds[i];
+
+		if (cmd->code != TPM2_CC_POLICY_PCR && cmd->code != TPM2_CC_POLICY_COUNTER_TIMER)
+			return -EOPNOTSUPP;
+		rc = tpm2_policy_step(policy, cmd, digest);
+		if (rc)
+			return rc;
+	}
+	return 0;
+}
+
+static int tpm2_policy_or(struct tpm2_policy *policy, u8 *digest)
+{
+	const struct tpm2_policy_cmd *cmd = &policy->cmds[0];
+	unsigned int count = policy->nr_paths;
+	u8 branch[TPM2_MAX_DIGEST_SIZE];
+	u16 size = policy->digest_size;
+	const u8 *p = cmd->params;
+	union tcg_hash_ctx hash;
+	unsigned int i;
+	int rc;
+
+	if (cmd->code != TPM2_CC_POLICY_OR || count < 2 || count > TPM2_MAX_POLICY_BRANCHES ||
+	    cmd->len != sizeof(u32) + count * (sizeof(u16) + size) ||
+	    get_unaligned_be32(p) != count)
+		return -EINVAL;
+
+	p += sizeof(u32);
+	tpm2_policy_hash_start(policy, &hash, digest, cmd->code);
+	for (i = 0; i < count; i++, p += size) {
+		if (get_unaligned_be16(p) != size)
+			return -EINVAL;
+		p += sizeof(u16);
+		rc = tpm2_policy_path(policy, policy->end[i], policy->end[i + 1], branch);
+		if (rc)
+			return rc;
+		if (crypto_memneq(branch, p, size))
+			return -EINVAL;
+		tcg_hash_update(policy->hash_alg, &hash, p, size);
+	}
+	tcg_hash_final(policy->hash_alg, &hash, digest);
+	return 0;
+}
+
 int tpm2_policy_verify(const struct tpm2_key_context *ctx)
 {
 	/* TPM2B size, type, nameAlg, objectAttributes, authPolicy size. */
 	const size_t auth_policy_offset = 4 * sizeof(u16) + sizeof(u32);
 	struct tpm2_policy *policy = ctx->policy;
 	u8 digest[TPM2_MAX_DIGEST_SIZE] = {};
-	unsigned int i;
+	unsigned int i = 0;
 	int rc;
 
 	if (ctx->pub_len < auth_policy_offset)
@@ -179,7 +257,14 @@ int tpm2_policy_verify(const struct tpm2_key_context *ctx)
 	    policy->digest_size || ctx->pub_len < auth_policy_offset + policy->digest_size)
 		return -EINVAL;
 
-	for (i = 0; i < policy->count; i++) {
+	if (policy->nr_paths) {
+		rc = tpm2_policy_or(policy, digest);
+		if (rc)
+			return rc;
+		i = 1;
+	}
+
+	for (; i < policy->end[0]; i++) {
 		rc = tpm2_policy_step(policy, &policy->cmds[i], digest);
 		if (rc)
 			return rc;
@@ -191,32 +276,84 @@ int tpm2_policy_verify(const struct tpm2_key_context *ctx)
 	return 0;
 }
 
-int tpm2_policy_run(struct tpm_chip *chip, const struct tpm2_policy *policy, u32 handle)
+static int tpm2_policy_assert(struct tpm_chip *chip,
+			      const struct tpm2_policy *policy, u32 handle,
+			      const struct tpm2_policy_cmd *cmd)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
-	unsigned int i;
-	int rc;
+	u16 len = cmd->len;
 
-	for (i = 0; i < policy->count; i++) {
-		const struct tpm2_policy_cmd *cmd = &policy->cmds[i];
-		u16 len = cmd->len;
+	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, cmd->code);
+	tpm_buf_append_u32(buf, handle);
+	if (cmd->code == TPM2_CC_POLICY_PCR) {
+		u16 size = policy->digest_size;
 
-		tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, cmd->code);
-		tpm_buf_append_u32(buf, handle);
-		if (cmd->code == TPM2_CC_POLICY_PCR) {
-			u16 size = policy->digest_size;
+		len -= size;
+		tpm_buf_append_u16(buf, size);
+		tpm_buf_append(buf, cmd->params + len, size);
+	} else if (cmd->code == TPM2_CC_POLICY_COUNTER_TIMER) {
+		tpm_buf_append_u16(buf, len - 2 * sizeof(u16));
+	}
+	tpm_buf_append(buf, cmd->params, len);
+	return tpm_transmit_cmd(chip, 0, NULL);
+}
 
-			len -= size;
-			tpm_buf_append_u16(buf, size);
-			tpm_buf_append(buf, cmd->params + len, size);
-		} else if (cmd->code == TPM2_CC_POLICY_COUNTER_TIMER) {
-			tpm_buf_append_u16(buf, len - 2 * sizeof(u16));
+static bool tpm2_policy_mismatch(u32 code, int rc)
+{
+	if (rc <= 0)
+		return false;
+	if (code == TPM2_CC_POLICY_PCR)
+		return tpm2_rc_value(rc) == TPM2_RC_VALUE;
+	return code == TPM2_CC_POLICY_COUNTER_TIMER && rc == TPM2_RC_POLICY;
+}
+
+static int tpm2_policy_try_paths(struct tpm_chip *chip,
+				 const struct tpm2_policy *policy, u32 handle)
+{
+	struct tpm_buf *buf = tpm_chip_buf(chip);
+	unsigned int n, i;
+	int rc = -EINVAL;
+
+	for (n = 0; n < policy->nr_paths; n++) {
+		unsigned int end = policy->end[n + 1];
+
+		if (n) {
+			tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_POLICY_RESTART);
+			tpm_buf_append_u32(buf, handle);
+			rc = tpm_transmit_cmd(chip, 0, NULL);
+			if (rc)
+				break;
 		}
-		tpm_buf_append(buf, cmd->params, len);
-		rc = tpm_transmit_cmd(chip, 0, "replaying TPMKey policy");
+		for (i = policy->end[n]; i < end; i++) {
+			const struct tpm2_policy_cmd *cmd = &policy->cmds[i];
+
+			rc = tpm2_policy_assert(chip, policy, handle, cmd);
+			if (tpm2_policy_mismatch(cmd->code, rc))
+				break;
+			if (rc)
+				return rc;
+		}
+		if (i == end)
+			break;
+	}
+	return rc;
+}
+
+int tpm2_policy_run(struct tpm_chip *chip, const struct tpm2_policy *policy, u32 handle)
+{
+	unsigned int i;
+	int rc;
+
+	if (policy->nr_paths) {
+		rc = tpm2_policy_try_paths(chip, policy, handle);
 		if (rc)
 			return rc;
 	}
 
+	for (i = 0; i < policy->end[0]; i++) {
+		rc = tpm2_policy_assert(chip, policy, handle, &policy->cmds[i]);
+		if (rc)
+			return rc;
+	}
 	return 0;
 }
diff --git a/security/keys/trusted-keys/trusted_tpm2_policy.h b/security/keys/trusted-keys/trusted_tpm2_policy.h
index 0ec034fbd398..04e800f81c3a 100644
--- a/security/keys/trusted-keys/trusted_tpm2_policy.h
+++ b/security/keys/trusted-keys/trusted_tpm2_policy.h
@@ -17,6 +17,8 @@ struct tpm2_policy_cmd {
 
 struct tpm2_policy {
 	unsigned int count;
+	unsigned int nr_paths;
+	u8 end[TPM2_MAX_POLICY_COMMANDS];
 	u16 hash_alg;
 	u16 digest_size;
 	u8 locality;
-- 
2.47.3

