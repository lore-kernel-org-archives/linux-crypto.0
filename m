Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466217;
	b=nwXSu9EIVYsHl9TcTHx6mslyLtILbTCPNGww2UHwlMq+m5g9Z2zia91cioeWUdPdy4uQ
	 OcEwFy74kq35aEd+eiH3WXIiPNd3BvtuKe7oKQ77GBiNod5vn2PodlJ6Kw/82LVhIsb1B
	 EsRCM+d5w/6dOiTMEFv+XlosecxlRgXfgUN6jcgfzCkuzQf9D9AEerC11XxJjKOlyLLef
	 bytqaKCfHnDf0nAsFRkc0FxT2OLOghm2pk2kdvwAr1eCWeAePcUw2pIwmIGZPCjgqp3+5
	 ZjOrL9qbs1xbiiBJ4RVl9n87MtnYNb0Rk0uIjo7LBCdf7DunHMf4jWqsgdHrz39O5Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466217;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=S07lCv7T30aGh+9CrHVlVsFJjHLfDJLTi2jlS0d1tJo=;
	b=M4PYeK8UMfgF+daD151szRPmGuCJ3jbrIxhWq0tKJ2PbSIiE9pZ/xT5o0NWWVQVoC14r
	 Dc8g2oB8x9cyLM1qLmyHZFWHdnPfup4FII12K873jYQSGjComS7FhwiyUwYO/tKvORGM5
	 H2tS18JV6AyajdcTDPMnd2KSh+i6uQpOAWuP6NIsvb8Y0bnyqRhJCILRrN1XkljcXOz2p
	 P41KlFAGWZ4YAF4abzazmQw/a7ysIaucfnSrWF7qjz4KnItvPm/aFy5e0CcOQ4MZzyNh5
	 Zw7Jru4DkOTRtP/U1mdoYLcLmZ1gQU0uUZm8MzsAq2x+jifcaoI/4j5i/3kGJ8kvZHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3DTUcp2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3C550606A6A3;
	Thu, 17 Dec 2026 00:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3DTUcp2
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 32CA01F00936;
	Thu, 17 Dec 2026 00:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466216;
	bh=S07lCv7T30aGh+9CrHVlVsFJjHLfDJLTi2jlS0d1tJo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P3DTUcp2MHHb5HGRxrOuMFGVerAlg1LJ7FITi5wkAAHoWgRPYF+KqXi4sSTYOr1fl
	 MVk7o7m3EqweUG9AlXqdMlC9KzP3nydkbZm7IqP0ZPddn6q2awAGjU12jE/8cT/x6a
	 qIOMStb+Lzo8GiZWEQq/9f/t5JUuEkU/bb9UKdk8mswhTe/0qya/qzRvOAMW0kjtH6
	 gu+KSLiotjQM0jbuzQQDXHU7TGNVUqkTGoToZw1ev3CNG/xQK3GqfbreUoly5c0FC/
	 Zn+bm+gPkFVcoteDolN2HL38TpDkmLFnUJ73+yS0H7TldLgQnTKPlct57VU+iJloiF
	 VlER5B1m+bn4Q==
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
Subject: [PATCH v4 33/37] KEYS: trusted: Support signed TPMKey policies with PolicyAuthorize
Date: Thu, 17 Dec 2026 02:07:58 +0200
Message-ID: <20261217000802.3450604-34-jarkko@kernel.org>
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

A school can provision laptops before the PCR values for the next OS image
are known. Bind each key to a signer and policyRef so the administrator can
approve an image without resealing every key.

Adapt James Bottomley's signed policies. Check each branch against the
first PolicyAuthorize and compute the approved digests before taking the
TPM, saving one PolicyGetDigest per branch.

Allocate signer state only for PolicyAuthorize. Of 24 commands, the main
policy takes at least one. Each branch with assertions needs at least two,
leaving room for 11 distinct digests. Signature-only branches share the
zero digest in slot 0.

Reuse the PolicyOR loop. Load the signer on the first signature check and
keep it across retries. Restart only on assertion or signature mismatch.
Skip branches whose PolicyCommandCode is not TPM2_Unseal, as the TPM
enforces it only at the authorized command. Use the TPM verification ticket
to authorize the matching branch, then run the common suffix.

Link: https://www.hansenpartnership.com/draft-bottomley-tpm2-keys.html#section-5
Link: https://lore.kernel.org/r/20240524130459.21510-7-James.Bottomley@HansenPartnership.com
Co-developed-by: James Bottomley <James.Bottomley@HansenPartnership.com>
Signed-off-by: James Bottomley <James.Bottomley@HansenPartnership.com>
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 include/linux/tcg.h                           |   3 +
 include/linux/tpm_command.h                   |   4 +
 .../keys/trusted-keys/trusted_tpm2_policy.c   | 226 +++++++++++++++++-
 .../keys/trusted-keys/trusted_tpm2_policy.h   |  13 +
 4 files changed, 239 insertions(+), 7 deletions(-)

diff --git a/include/linux/tcg.h b/include/linux/tcg.h
index e85ec46d9aa3..cea8f0180ec2 100644
--- a/include/linux/tcg.h
+++ b/include/linux/tcg.h
@@ -14,6 +14,9 @@ enum tcg_algorithm {
 	TCG_ALG_SHA512		= 0x000D,
 	TCG_ALG_NULL		= 0x0010,
 	TCG_ALG_SM3_256		= 0x0012,
+	TCG_ALG_RSASSA		= 0x0014,
+	TCG_ALG_RSAPSS		= 0x0016,
+	TCG_ALG_ECDSA		= 0x0018,
 	TCG_ALG_ECC		= 0x0023,
 	TCG_ALG_CFB		= 0x0043,
 };
diff --git a/include/linux/tpm_command.h b/include/linux/tpm_command.h
index 0528a6e3bf92..ccaf74fab969 100644
--- a/include/linux/tpm_command.h
+++ b/include/linux/tpm_command.h
@@ -186,6 +186,7 @@ enum tpm2_structures {
 	TPM2_ST_NO_SESSIONS	= 0x8001,
 	TPM2_ST_SESSIONS	= 0x8002,
 	TPM2_ST_CREATION	= 0x8021,
+	TPM2_ST_VERIFIED	= 0x8022,
 };
 
 /* Indicates from what layer of the software stack the error comes from */
@@ -197,6 +198,7 @@ enum tpm2_return_codes {
 	TPM2_RC_HASH		= 0x0083, /* RC_FMT1 */
 	TPM2_RC_VALUE		= 0x0084,
 	TPM2_RC_HANDLE		= 0x008B,
+	TPM2_RC_SIGNATURE	= 0x009B,
 	TPM2_RC_INTEGRITY	= 0x009F,
 	TPM2_RC_INITIALIZE	= 0x0100, /* RC_VER1 */
 	TPM2_RC_FAILURE		= 0x0101,
@@ -227,6 +229,8 @@ enum tpm2_command_codes {
 	TPM2_CC_CONTEXT_LOAD		= 0x0161,
 	TPM2_CC_CONTEXT_SAVE		= 0x0162,
 	TPM2_CC_FLUSH_CONTEXT		= 0x0165,
+	TPM2_CC_LOAD_EXTERNAL		= 0x0167,
+	TPM2_CC_POLICY_AUTHORIZE	= 0x016A,
 	TPM2_CC_POLICY_AUTH_VALUE	= 0x016B,
 	TPM2_CC_POLICY_COMMAND_CODE	= 0x016C,
 	TPM2_CC_POLICY_COUNTER_TIMER	= 0x016D,
diff --git a/security/keys/trusted-keys/trusted_tpm2_policy.c b/security/keys/trusted-keys/trusted_tpm2_policy.c
index 143ad6215f19..41ffdfae2ff6 100644
--- a/security/keys/trusted-keys/trusted_tpm2_policy.c
+++ b/security/keys/trusted-keys/trusted_tpm2_policy.c
@@ -31,9 +31,12 @@ int tpm2_key_policy_code(void *context, size_t hdrlen, unsigned char tag,
 
 	policy = ctx->policy;
 	if (!policy) {
-		policy = kzalloc_obj(*policy);
+		u8 nr_signers = code == TPM2_CC_POLICY_AUTHORIZE;
+
+		policy = kzalloc_flex(*policy, signer, nr_signers);
 		if (!policy)
 			return -ENOMEM;
+		policy->nr_signers = nr_signers;
 		ctx->policy = policy;
 	} else if (policy->count >= ARRAY_SIZE(policy->cmds)) {
 		return -E2BIG;
@@ -195,7 +198,8 @@ static int tpm2_policy_path(struct tpm2_policy *policy, unsigned int start,
 	for (i = start; i < end; i++) {
 		struct tpm2_policy_cmd *cmd = &policy->cmds[i];
 
-		if (cmd->code != TPM2_CC_POLICY_PCR && cmd->code != TPM2_CC_POLICY_COUNTER_TIMER)
+		if (cmd->code != TPM2_CC_POLICY_PCR && cmd->code != TPM2_CC_POLICY_COUNTER_TIMER &&
+		    !(policy->nr_signers && cmd->code == TPM2_CC_POLICY_COMMAND_CODE))
 			return -EOPNOTSUPP;
 		rc = tpm2_policy_step(policy, cmd, digest);
 		if (rc)
@@ -215,7 +219,7 @@ static int tpm2_policy_or(struct tpm2_policy *policy, u8 *digest)
 	unsigned int i;
 	int rc;
 
-	if (cmd->code != TPM2_CC_POLICY_OR || count < 2 || count > TPM2_MAX_POLICY_BRANCHES ||
+	if (count < 2 || count > TPM2_MAX_POLICY_BRANCHES ||
 	    cmd->len != sizeof(u32) + count * (sizeof(u16) + size) ||
 	    get_unaligned_be32(p) != count)
 		return -EINVAL;
@@ -237,6 +241,94 @@ static int tpm2_policy_or(struct tpm2_policy *policy, u8 *digest)
 	return 0;
 }
 
+static void tpm2_policy_hash_ref(const struct tpm2_policy *policy,
+				 union tcg_hash_ctx *hash, u16 alg,
+				 const u8 *digest, u8 *out)
+{
+	const struct tpm2_policy_signer *signer = policy->signer;
+	const u8 *ref;
+
+	ref = policy->cmds[0].params + signer->pub_len + sizeof(u16);
+	tcg_hash_init(alg, hash);
+	tcg_hash_update(alg, hash, digest, policy->digest_size);
+	tcg_hash_update(alg, hash, ref, signer->ref_len);
+	tcg_hash_final(alg, hash, out);
+}
+
+static int tpm2_policy_signer(struct tpm2_policy *policy, u8 *digest)
+{
+	const struct tpm2_policy_cmd *cmd = &policy->cmds[0];
+	struct tpm2_policy_signer *signer = policy->signer;
+	const u8 *pub = cmd->params;
+	u16 alg = policy->hash_alg;
+	union tcg_hash_ctx hash;
+	unsigned int len, ref;
+
+	if (cmd->len < sizeof(u16))
+		return -EINVAL;
+	len = get_unaligned_be16(pub) + sizeof(u16);
+	if (len < 3 * sizeof(u16) || len + 2 * sizeof(u16) > cmd->len)
+		return -EINVAL;
+	ref = get_unaligned_be16(pub + len);
+	if (ref > TPM2_MAX_DIGEST_SIZE || len + 2 * sizeof(u16) + ref != cmd->len ||
+	    get_unaligned_be16(pub + cmd->len - sizeof(u16)) != TCG_ALG_NULL)
+		return -EINVAL;
+	signer->pub_len = len;
+	signer->ref_len = ref;
+	signer->alg = get_unaligned_be16(pub + 2 * sizeof(u16));
+	if (!tcg_hash_digestsize(signer->alg))
+		return -EOPNOTSUPP;
+
+	put_unaligned_be16(signer->alg, signer->name);
+	tcg_hash_init(signer->alg, &hash);
+	tcg_hash_update(signer->alg, &hash, pub + sizeof(u16), len - sizeof(u16));
+	tcg_hash_final(signer->alg, &hash, signer->name + sizeof(u16));
+
+	tpm2_policy_hash_start(policy, &hash, digest, cmd->code);
+	tcg_hash_update(alg, &hash, signer->name, sizeof(u16) + tcg_hash_digestsize(signer->alg));
+	tcg_hash_final(alg, &hash, digest);
+	tpm2_policy_hash_ref(policy, &hash, alg, digest, digest);
+	return 0;
+}
+
+static int tpm2_policy_signed(struct tpm2_policy *policy)
+{
+	const struct tpm2_policy_cmd *root = &policy->cmds[0];
+	struct tpm2_policy_signer *signer = policy->signer;
+	unsigned int prefix = root->len - sizeof(u16);
+	unsigned int n, nr = 0;
+	int rc;
+
+	for (n = 0; n < policy->nr_paths; n++) {
+		unsigned int end = policy->end[n + 1] - 1;
+		unsigned int start = policy->end[n];
+		u8 index = start == end ? 0 : ++nr;
+		struct tpm2_policy_cmd *cmd;
+
+		cmd = &policy->cmds[end];
+		signer->digest_index[n] = index;
+		rc = tpm2_policy_path(policy, start, end, signer->approved[index]);
+		if (rc)
+			return rc;
+		if (cmd->code != TPM2_CC_POLICY_AUTHORIZE || cmd->len <= prefix + 2 * sizeof(u16) ||
+		    memcmp(cmd->params, root->params, prefix))
+			return -EINVAL;
+		cmd->params += prefix;
+		cmd->len -= prefix;
+		switch (get_unaligned_be16(cmd->params)) {
+		case TCG_ALG_RSASSA:
+		case TCG_ALG_RSAPSS:
+		case TCG_ALG_ECDSA:
+			break;
+		default:
+			return -EOPNOTSUPP;
+		}
+		if (get_unaligned_be16(cmd->params + sizeof(u16)) != signer->alg)
+			return -EINVAL;
+	}
+	return 0;
+}
+
 int tpm2_policy_verify(const struct tpm2_key_context *ctx)
 {
 	/* TPM2B size, type, nameAlg, objectAttributes, authPolicy size. */
@@ -258,7 +350,15 @@ int tpm2_policy_verify(const struct tpm2_key_context *ctx)
 		return -EINVAL;
 
 	if (policy->nr_paths) {
-		rc = tpm2_policy_or(policy, digest);
+		if (policy->nr_signers) {
+			rc = tpm2_policy_signer(policy, digest);
+			if (!rc)
+				rc = tpm2_policy_signed(policy);
+		} else if (policy->cmds[0].code == TPM2_CC_POLICY_OR) {
+			rc = tpm2_policy_or(policy, digest);
+		} else {
+			return -EINVAL;
+		}
 		if (rc)
 			return rc;
 		i = 1;
@@ -307,15 +407,107 @@ static bool tpm2_policy_mismatch(u32 code, int rc)
 	return code == TPM2_CC_POLICY_COUNTER_TIMER && rc == TPM2_RC_POLICY;
 }
 
+static int tpm2_policy_load_signer(struct tpm_chip *chip,
+				   const struct tpm2_policy *policy, u32 *handle)
+{
+	const struct tpm2_policy_signer *signer = policy->signer;
+	u16 size = tcg_hash_digestsize(signer->alg);
+	struct tpm_buf *buf = tpm_chip_buf(chip);
+	const u8 *pub = policy->cmds[0].params;
+	u16 name_len = sizeof(u16) + size;
+	const u8 *rsp;
+	u32 key;
+	int rc;
+
+	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_LOAD_EXTERNAL);
+	tpm_buf_append_u16(buf, 0);
+	tpm_buf_append(buf, pub, signer->pub_len);
+	tpm_buf_append_u32(buf, TPM2_RH_OWNER);
+	rc = tpm_transmit_cmd(chip, sizeof(key), NULL);
+	if (rc)
+		return rc;
+	rsp = buf->data + TPM_HEADER_SIZE;
+	key = get_unaligned_be32(rsp);
+	if (tpm2_handle_mso(key) != TPM2_MSO_VOLATILE)
+		return -EFAULT;
+	if (buf->length != TPM_HEADER_SIZE + sizeof(key) + sizeof(u16) + name_len ||
+	    get_unaligned_be16(rsp + sizeof(key)) != name_len ||
+	    memcmp(rsp + sizeof(key) + sizeof(u16), signer->name, name_len)) {
+		tpm2_flush_context(chip, key);
+		return -EFAULT;
+	}
+
+	*handle = key;
+	return 0;
+}
+
+struct tpm2_verified_ticket {
+	__be16 tag;
+	__be32 hierarchy;
+	__be16 size;
+	u8 digest[TPM2_MAX_DIGEST_SIZE];
+} __packed;
+
+static int tpm2_policy_authorize(struct tpm_chip *chip,
+				 const struct tpm2_policy *policy, u32 handle,
+				 u32 key, unsigned int n)
+{
+	const struct tpm2_policy_cmd *sig = &policy->cmds[policy->end[n + 1] - 1];
+	const struct tpm2_policy_signer *signer = policy->signer;
+	const u8 *approved = signer->approved[signer->digest_index[n]];
+	const size_t header = offsetof(struct tpm2_verified_ticket, digest);
+	const u8 *ref = policy->cmds[0].params + signer->pub_len;
+	u16 size = tcg_hash_digestsize(signer->alg);
+	struct tpm_buf *buf = tpm_chip_buf(chip);
+	struct tpm2_verified_ticket ticket;
+	u16 name_len = sizeof(u16) + size;
+	u8 digest[TPM2_MAX_DIGEST_SIZE];
+	union tcg_hash_ctx hash;
+	u16 len;
+	int rc;
+
+	tpm2_policy_hash_ref(policy, &hash, signer->alg, approved, digest);
+
+	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_VERIFY_SIGNATURE);
+	tpm_buf_append_u32(buf, key);
+	tpm_buf_append_u16(buf, size);
+	tpm_buf_append(buf, digest, size);
+	tpm_buf_append(buf, sig->params, sig->len);
+	rc = tpm_transmit_cmd(chip, header, NULL);
+	if (rc)
+		return rc;
+
+	len = tpm_buf_length(buf) - TPM_HEADER_SIZE;
+	if (len <= header || len > sizeof(ticket))
+		return -EFAULT;
+	memcpy(&ticket, buf->data + TPM_HEADER_SIZE, len);
+	if (be16_to_cpu(ticket.tag) != TPM2_ST_VERIFIED ||
+	    be32_to_cpu(ticket.hierarchy) != TPM2_RH_OWNER ||
+	    be16_to_cpu(ticket.size) != len - header)
+		return -EFAULT;
+
+	tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_POLICY_AUTHORIZE);
+	tpm_buf_append_u32(buf, handle);
+	tpm_buf_append_u16(buf, policy->digest_size);
+	tpm_buf_append(buf, approved, policy->digest_size);
+	tpm_buf_append(buf, ref, sizeof(u16) + signer->ref_len);
+	tpm_buf_append_u16(buf, name_len);
+	tpm_buf_append(buf, signer->name, name_len);
+	tpm_buf_append(buf, (const u8 *)&ticket, len);
+	return tpm_transmit_cmd(chip, 0, NULL);
+}
+
 static int tpm2_policy_try_paths(struct tpm_chip *chip,
 				 const struct tpm2_policy *policy, u32 handle)
 {
 	struct tpm_buf *buf = tpm_chip_buf(chip);
+	bool authorize = policy->nr_signers;
 	unsigned int n, i;
 	int rc = -EINVAL;
+	u32 key = 0;
 
 	for (n = 0; n < policy->nr_paths; n++) {
-		unsigned int end = policy->end[n + 1];
+		unsigned int end = policy->end[n + 1] - authorize;
 
 		if (n) {
 			tpm_buf_reset(buf, TPM2_ST_NO_SESSIONS, TPM2_CC_POLICY_RESTART);
@@ -327,15 +519,35 @@ static int tpm2_policy_try_paths(struct tpm_chip *chip,
 		for (i = policy->end[n]; i < end; i++) {
 			const struct tpm2_policy_cmd *cmd = &policy->cmds[i];
 
+			/* The TPM enforces PolicyCommandCode only at Unseal. */
+			if (cmd->code == TPM2_CC_POLICY_COMMAND_CODE &&
+			    get_unaligned_be32(cmd->params) != TPM2_CC_UNSEAL) {
+				rc = -EPERM;
+				break;
+			}
 			rc = tpm2_policy_assert(chip, policy, handle, cmd);
 			if (tpm2_policy_mismatch(cmd->code, rc))
 				break;
+			if (rc)
+				goto out_flush;
+		}
+		if (i != end)
+			continue;
+		if (!authorize)
+			break;
+		if (!key) {
+			rc = tpm2_policy_load_signer(chip, policy, &key);
 			if (rc)
 				return rc;
 		}
-		if (i == end)
+		rc = tpm2_policy_authorize(chip, policy, handle, key, n);
+		if (rc <= 0 || tpm2_rc_value(rc) != TPM2_RC_SIGNATURE)
 			break;
 	}
+
+out_flush:
+	if (key)
+		tpm2_flush_context(chip, key);
 	return rc;
 }
 
@@ -350,7 +562,7 @@ int tpm2_policy_run(struct tpm_chip *chip, const struct tpm2_policy *policy, u32
 			return rc;
 	}
 
-	for (i = 0; i < policy->end[0]; i++) {
+	for (i = policy->nr_signers; i < policy->end[0]; i++) {
 		rc = tpm2_policy_assert(chip, policy, handle, &policy->cmds[i]);
 		if (rc)
 			return rc;
diff --git a/security/keys/trusted-keys/trusted_tpm2_policy.h b/security/keys/trusted-keys/trusted_tpm2_policy.h
index 04e800f81c3a..4fc43c246516 100644
--- a/security/keys/trusted-keys/trusted_tpm2_policy.h
+++ b/security/keys/trusted-keys/trusted_tpm2_policy.h
@@ -5,9 +5,11 @@
 #define TRUSTED_TPM2_POLICY_H
 
 #include <linux/errno.h>
+#include <linux/math.h>
 #include <linux/tpm.h>
 
 #define TPM2_MAX_POLICY_COMMANDS	24
+#define TPM2_MAX_POLICY_DIGESTS		DIV_ROUND_UP(TPM2_MAX_POLICY_COMMANDS, 2)
 
 struct tpm2_policy_cmd {
 	u32 code;
@@ -15,6 +17,15 @@ struct tpm2_policy_cmd {
 	const u8 *params;
 };
 
+struct tpm2_policy_signer {
+	u16 alg;
+	u16 pub_len;
+	u16 ref_len;
+	u8 name[TPM2_MAX_NAME_SIZE];
+	u8 approved[TPM2_MAX_POLICY_DIGESTS][TPM2_MAX_DIGEST_SIZE];
+	u8 digest_index[TPM2_MAX_POLICY_COMMANDS];
+};
+
 struct tpm2_policy {
 	unsigned int count;
 	unsigned int nr_paths;
@@ -23,7 +34,9 @@ struct tpm2_policy {
 	u16 digest_size;
 	u8 locality;
 	bool auth_value;
+	u8 nr_signers;
 	struct tpm2_policy_cmd cmds[TPM2_MAX_POLICY_COMMANDS];
+	struct tpm2_policy_signer signer[] __counted_by(nr_signers);
 };
 
 struct tpm2_key_context {
-- 
2.47.3

