Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734350;
	b=oh9D+iOUlPwNytpiee1QuH7SoLzsomdpyPqdT2pWhv/nS8bPvnhxwPy3WeoVtipJoPqz
	 Rx7RMRbjBQboA3UhNIpQyJo+aZeeuSTDZ/A79KJrLYAMZPVzEyhtZ9RtBf2mNO/FXYDVu
	 pZjBg2pK98FxgMzb4R4XFjY6fbZei5cw6ztzUdnzlmmDtmztZo3X0d51oVWUXCGeiFqtB
	 h6uFj2tF5dCTnm4GOWYdMVJs+ib9Y4WYP6xT6CP888LghLU1N/g7ozDmz879RX53GldC7
	 a7pTIQZpGRcpT6qbQ+RUbO/HbTYVGA0j33Ignc9ydIx8hPVw0sB8JM5p1pcpG7dIS4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734350;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pxWFZSPijX+IxU+iXYyzhmAZC8yrI6pIBQbuYLiDZgM=;
	b=eAu5IF6lVwDn4ts7TfNRI5nBeaowvvIAQlyjiac0tG1622zQLOtc1UgAiBnkO9SSNMuM
	 1dM4qzUXeF9QLK531MNyKOMuSQksveSyjpQ/kmbmX7W7rN/m9TjZZzVmjprhj3gQnfhZw
	 S+6ao8hnnok53LDsaDg/3zvCww05sIBg8v0jF8ZJJ4FLQGHtlZFfgrCmarzKRXdgmY5gA
	 J/0oRcIB/qzJe2eLejR0XpU7DmLMas6e8EFvM5X0Nx2IbPZbBp4p1hN6DHinM3coclGj7
	 E0UHnOe0YGRhsXbvFU273XMwvpxoGLlUoKh25qLRbqGiZZS/tE4h4iXkouMKkz6IXTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpU+Hzmm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C2C51606A33E;
	Sun, 20 Dec 2026 02:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpU+Hzmm
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D20D61F000DA;
	Sun, 20 Dec 2026 02:39:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734350;
	bh=pxWFZSPijX+IxU+iXYyzhmAZC8yrI6pIBQbuYLiDZgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kpU+HzmmriKhTRt06g3PlcfTRQNPuXp5zfHzvND/asxGbtRMYEFWFIcocb8wyQ52F
	 NSngWn0kBJDgNYwMIfU6snzOqH+ACE6YjToYZeNtAo0CMfYn83Xzx5IKttAVIZ788d
	 vItdbQFYJA7geCaBjmj3Z3akvBmZXpKYYTfYyAirs02nxr+ZfQH8JXJZ1ArK0G89N0
	 zW393/m+h3pmMDCb0g8kwDdsxTu7R5bewBNBcfTQSy8A8zlihRI9amhR74paHhwgOQ
	 Xk7CiK+ThowbKgbTJtY6hcz+mWHAvvFWhP+CbMNgtvEhPHB5MWHZm1Fbbctp3+WYAt
	 z16yUMa4X5Iug==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v2 17/25] tpm: Use a static parameter body in tpm2_create_primary()
Date: Sun, 20 Dec 2026 04:37:40 +0200
Message-ID: <20261220023749.2382873-18-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220023749.2382873-1-jarkko@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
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

TPM2_CreatePrimary allocates an 8 KiB scratch buffer for 40 bytes of
constant parameters. Append a packed big-endian structure instead.
Derive both TPM2B lengths from their contents and check the total size
at build time.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-sessions.c | 139 ++++++++++++++-----------------
 1 file changed, 62 insertions(+), 77 deletions(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index e285ecc01384..0ccf7bb7497c 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -1236,93 +1236,78 @@ static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
 static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
 			       u32 *handle, u8 *name)
 {
-	struct tpm_buf *template __free(kfree) = NULL;
+	/*
+	 * User space must be able to recreate and certify the NULL primary.
+	 * Follow TCG TPM v2.0 Provisioning Guidance for the SRK ECC key H
+	 * template (H has zero size unique points).
+	 */
+	static const struct {
+		struct {
+			__be16 size;
+			struct {
+				__be16 user_auth_size;
+				__be16 data_size;
+			} __packed sensitive;
+		} __packed in_sensitive;
+		struct {
+			__be16 size;
+			struct {
+				__be16 object_type;
+				__be16 name_alg;
+				__be32 object_attributes;
+				__be16 auth_policy_size;
+				struct {
+					struct {
+						__be16 algorithm;
+						__be16 key_bits;
+						__be16 mode;
+					} __packed symmetric;
+					__be16 scheme;
+					__be16 curve_id;
+					__be16 kdf;
+				} __packed parameters;
+				struct {
+					__be16 x_size;
+					__be16 y_size;
+				} __packed unique;
+			} __packed public_area;
+		} __packed in_public;
+		__be16 outside_info_size;
+		__be32 creation_pcr_count;
+	} __packed body = {
+		.in_sensitive.size = cpu_to_be16(sizeof(body.in_sensitive.sensitive)),
+		.in_public.size = cpu_to_be16(sizeof(body.in_public.public_area)),
+		.in_public.public_area = {
+			.object_type = cpu_to_be16(TPM_ALG_ECC),
+			.name_alg = cpu_to_be16(TPM_ALG_SHA256),
+			.object_attributes = cpu_to_be32(TPM2_OA_NULL_KEY),
+			.parameters = {
+				.symmetric = {
+					.algorithm = cpu_to_be16(TPM_ALG_AES),
+					.key_bits = cpu_to_be16(AES_KEY_BITS),
+					.mode = cpu_to_be16(TPM_ALG_CFB),
+				},
+				.scheme = cpu_to_be16(TPM_ALG_NULL),
+				.curve_id = cpu_to_be16(TPM2_ECC_NIST_P256),
+				.kdf = cpu_to_be16(TPM_ALG_NULL),
+			},
+		},
+	};
 	struct tpm_buf *buf = tpm_chip_buf(chip);
 	int rc;
 
-	template = kzalloc(TPM_BUFSIZE, GFP_KERNEL);
-	if (!template)
-		return -ENOMEM;
+	static_assert(sizeof(body) == 40);
 
 	tpm_buf_init(buf, TPM2_ST_SESSIONS, TPM2_CC_CREATE_PRIMARY);
-	tpm_buf_init_sized(template);
-
-	/*
-	 * create the template.  Note: in order for userspace to
-	 * verify the security of the system, it will have to create
-	 * and certify this NULL primary, meaning all the template
-	 * parameters will have to be identical, so conform exactly to
-	 * the TCG TPM v2.0 Provisioning Guidance for the SRK ECC
-	 * key H template (H has zero size unique points)
-	 */
-
-	/* key type */
-	tpm_buf_append_u16(template, TPM_ALG_ECC);
-
-	/* name algorithm */
-	tpm_buf_append_u16(template, TPM_ALG_SHA256);
-
-	/* object properties */
-	tpm_buf_append_u32(template, TPM2_OA_NULL_KEY);
-
-	/* sauth policy (empty) */
-	tpm_buf_append_u16(template, 0);
-
-	/* BEGIN parameters: key specific; for ECC*/
-
-	/* symmetric algorithm */
-	tpm_buf_append_u16(template, TPM_ALG_AES);
-
-	/* bits for symmetric algorithm */
-	tpm_buf_append_u16(template, AES_KEY_BITS);
-
-	/* algorithm mode (must be CFB) */
-	tpm_buf_append_u16(template, TPM_ALG_CFB);
-
-	/* scheme (NULL means any scheme) */
-	tpm_buf_append_u16(template, TPM_ALG_NULL);
-
-	/* ECC Curve ID */
-	tpm_buf_append_u16(template, TPM2_ECC_NIST_P256);
-
-	/* KDF Scheme */
-	tpm_buf_append_u16(template, TPM_ALG_NULL);
-
-	/* unique: key specific; for ECC it is two zero size points */
-	tpm_buf_append_u16(template, 0);
-	tpm_buf_append_u16(template, 0);
-
-	/* END parameters */
-
-	/* primary handle */
 	tpm_buf_append_u32(buf, hierarchy);
 	tpm_buf_append_empty_auth(buf, TPM2_RS_PW);
-
-	/* sensitive create size is 4 for two empty buffers */
-	tpm_buf_append_u16(buf, 4);
-
-	/* sensitive create auth data (empty) */
-	tpm_buf_append_u16(buf, 0);
-
-	/* sensitive create sensitive data (empty) */
-	tpm_buf_append_u16(buf, 0);
-
-	/* the public template */
-	tpm_buf_append(buf, template->data, template->length);
-
-	/* outside info (empty) */
-	tpm_buf_append_u16(buf, 0);
-
-	/* creation PCR (none) */
-	tpm_buf_append_u32(buf, 0);
+	tpm_buf_append(buf, &body, sizeof(body));
 
 	rc = tpm_transmit_cmd(chip, 0, "TPM2_CreatePrimary");
+	if (rc)
+		return rc;
 
-	if (rc == TPM2_RC_SUCCESS)
-		rc = tpm2_parse_create_primary(chip, buf, handle, hierarchy,
-					       name);
-
-	return rc;
+	return tpm2_parse_create_primary(chip, buf, handle, hierarchy, name);
 }
 
 static int tpm2_create_null_primary(struct tpm_chip *chip)
-- 
2.47.3

