Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466171;
	b=bgpgvELIuAy0lXJpDM55RdSTMVOghilFxv72Ya2/Qc4MJAjjMKfsm9QhSqM8Gmdx6vZj
	 aY/OFxMp5OPKpQH8tp+dhTWqZ39wkvi5tSC/BWNODtubqq5KaG1c+lJiZr7zmw0aFR/bZ
	 A1X0z2p9GeIRnERDyKih9uJMw1K2URsrDmMKqFOi/xnKtiJZuI7GGy/fIE5PSSeG/++S2
	 Ey/m7MrgSTb5qDWOkTvAvxEelX1ECHYtMehmxN89E8FPcx6Cm3XfEFPAViVsQ7EzvAx6u
	 /T6GzKd8cWVnhW1Pr/mdz6JKRUy2LClwLRax2oFuBxfb51nq2ytvBjDpNFbpYp6hjag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466171;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F5E24c1ZGWoKRHrqJ9J2fTdvrJEjBmQwEmFfBatnffY=;
	b=BEnbYjlR8dAJlUqT/IEuSUzweSGfiMFvvtUgfgw+cwaCN6jBHSHQ3cg4604fk4NW8/1Q
	 Du7eqRIahZCBgeSiytMW7plfgi0TVZ+glCwgNbgVXVxEacDD+48KUgirRGWldP9H5IrZd
	 f/m7YtoBfX8h9LA33MTyb4ue/jDe9SKc4C79w40ELe6Gf7lGsYRZJMmTANUpV8JNo3qso
	 t0FWfoYACinxIkUYAwRxS8ucNoB4Hub73bEJ1l+2i2i38rGRuLHd7VCQZKReV1gTvJlDg
	 DeknPiCDo0IHQRnpsy3VID85Zr3oTr1k29qYSrmybEpqQqMVrMcM6w8Pgb25nTVbQnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iK4VwS6B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0A5C4606A32A;
	Thu, 17 Dec 2026 00:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iK4VwS6B
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 374E61F00936;
	Thu, 17 Dec 2026 00:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466170;
	bh=F5E24c1ZGWoKRHrqJ9J2fTdvrJEjBmQwEmFfBatnffY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iK4VwS6BN0/nMQnQGE+mdYKzx8CAun2V/2rqQLWcbtowp5MXpUw/opDOa20KUipoZ
	 Jvm/SW3o68hKAqcb6EIRTu6oAICOcfjL0G+pXFhOf6BWvmlCHSEZelf6YCOkeCIAVT
	 6i3dthnCF6VVx2eL8tmHskYNzI1FLlOGUO0iqwkYs3AkDBd7/mWDkRmo0tNtv//FMz
	 c50Gp4h+gBHJBFTEEie9VKz6C5PzAj5rfbQ8lNi/4mcbgZHvmT8JhfRpryef8onjXC
	 TT/rHhJAmlksRKtYn77IgX9ZqJlKYUh0lwafyi6J3kyhHx+//Z6anIytA+EhlKUj6Y
	 IZ7ySgO98R4Qg==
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
Subject: [PATCH v4 21/37] tpm: Export tpm2_create_primary()
Date: Thu, 17 Dec 2026 02:07:46 +0200
Message-ID: <20261217000802.3450604-22-jarkko@kernel.org>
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

Trusted keys need TPM2_CreatePrimary even without bus encryption.
Move tpm2_create_primary() and its response parser to tpm2-cmd.c
and export the command independently of CONFIG_TCG_TPM2_HMAC.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-cmd.c      | 344 +++++++++++++++++++++++++++++++
 drivers/char/tpm/tpm2-sessions.c | 337 +-----------------------------
 include/linux/tpm.h              |   1 +
 3 files changed, 346 insertions(+), 336 deletions(-)

diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
index 89a9daa875da..dc6239395cd7 100644
--- a/drivers/char/tpm/tpm2-cmd.c
+++ b/drivers/char/tpm/tpm2-cmd.c
@@ -776,3 +776,347 @@ int tpm2_read_public(struct tpm_chip *chip, u32 handle, void *name)
 	return name_size_alg;
 }
 EXPORT_SYMBOL_GPL(tpm2_read_public);
+
+/*
+ * A mask containing the object attributes for the kernel held null primary key
+ * used in HMAC encryption. For more information on specific attributes look up
+ * to "8.3 TPMA_OBJECT (Object Attributes)".
+ */
+#define TPM2_OA_NULL_KEY ( \
+	TPM2_OA_NO_DA | \
+	TPM2_OA_FIXED_TPM | \
+	TPM2_OA_FIXED_PARENT | \
+	TPM2_OA_SENSITIVE_DATA_ORIGIN |	\
+	TPM2_OA_USER_WITH_AUTH | \
+	TPM2_OA_DECRYPT | \
+	TPM2_OA_RESTRICTED)
+
+/**
+ * tpm2_parse_create_primary() - parse the data returned from TPM_CC_CREATE_PRIMARY
+ *
+ * @chip:	The TPM the primary was created under
+ * @buf:	The response buffer from the chip
+ * @handle:	pointer to be filled in with the return handle of the primary
+ * @hierarchy:	The hierarchy the primary was created for
+ * @name:	pointer to be filled in with the primary key name
+ *
+ * Return:
+ * * 0		- OK
+ * * -errno	- A system error
+ * * TPM_RC	- A TPM error
+ */
+static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
+				     u32 *handle, u32 hierarchy, u8 *name)
+{
+	struct tpm_header *head = (struct tpm_header *)buf->data;
+	off_t offset_r = TPM_HEADER_SIZE, offset_t;
+	u32 total_len = be32_to_cpu(head->length);
+	u8 resp_name[TPM2_NULL_NAME_SIZE];
+	u32 val32, param_len, keyhandle;
+#ifdef CONFIG_TCG_TPM2_HMAC
+	const u8 *ec_x, *ec_y;
+#endif
+	int rc = -EIO;
+	u16 val, len;
+
+	if (!tpm_buf_read_u32(buf, &offset_r, &keyhandle))
+		return -EIO;
+
+	if (!tpm_buf_read_u32(buf, &offset_r, &param_len))
+		goto err;
+	if (total_len < TPM_HEADER_SIZE + 8 ||
+	    param_len > total_len - TPM_HEADER_SIZE - 8)
+		goto err_inval;
+
+	/*
+	 * param_len doesn't include the header, but all the other
+	 * lengths and offsets do, so add it to parm len to make
+	 * the comparisons easier
+	 */
+	param_len += TPM_HEADER_SIZE;
+
+	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+		goto err;
+	offset_t = offset_r;
+	offset_r += len;
+	if (offset_r > param_len || offset_r > tpm_buf_length(buf))
+		goto err_inval;
+
+	/*
+	 * Now we have the public area, compute the name of the object.
+	 */
+	put_unaligned_be16(TCG_ALG_SHA256, resp_name);
+	sha256(&buf->data[offset_t], len, resp_name + 2);
+
+	/* validate the public key */
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
+
+	/* key type (must be what we asked for) */
+	if (val != TCG_ALG_ECC)
+		goto err_inval;
+
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
+
+	/* name algorithm */
+	if (val != TCG_ALG_SHA256)
+		goto err_inval;
+
+	if (!tpm_buf_read_u32(buf, &offset_t, &val32))
+		goto err;
+
+	/* object properties */
+	if (val32 != TPM2_OA_NULL_KEY)
+		goto err_inval;
+
+	/* auth policy (empty) */
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
+	if (val != 0)
+		goto err_inval;
+
+	/* symmetric key parameters */
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
+	if (val != TCG_ALG_AES)
+		goto err_inval;
+
+	/* symmetric key length */
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
+	if (val != AES_KEYSIZE_128 * BITS_PER_BYTE)
+		goto err_inval;
+
+	/* symmetric encryption scheme */
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
+	if (val != TCG_ALG_CFB)
+		goto err_inval;
+
+	/* signing scheme */
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
+	if (val != TCG_ALG_NULL)
+		goto err_inval;
+
+	/* ECC Curve */
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
+	if (val != TPM2_ECC_NIST_P256)
+		goto err_inval;
+
+	/* KDF Scheme */
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
+	if (val != TCG_ALG_NULL)
+		goto err_inval;
+
+	/* extract public key (x and y points) */
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
+	if (val != EC_PT_SZ || offset_t + val > offset_r)
+		goto err_inval;
+#ifdef CONFIG_TCG_TPM2_HMAC
+	ec_x = &buf->data[offset_t];
+#endif
+	offset_t += val;
+
+	if (!tpm_buf_read_u16(buf, &offset_t, &val))
+		goto err;
+	if (val != EC_PT_SZ || offset_t + val > offset_r)
+		goto err_inval;
+#ifdef CONFIG_TCG_TPM2_HMAC
+	ec_y = &buf->data[offset_t];
+#endif
+	offset_t += val;
+
+	/* should have exactly consumed the TPM2B public structure */
+	if (offset_t != offset_r)
+		goto err_inval;
+
+	/* creation data (skip) */
+	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+		goto err;
+	offset_r += len;
+	if (offset_r > param_len)
+		goto err_inval;
+
+	/* creation digest (must be sha256) */
+	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+		goto err;
+	offset_r += len;
+	if (len != SHA256_DIGEST_SIZE || offset_r > param_len)
+		goto err_inval;
+
+	/* TPMT_TK_CREATION follows */
+	/* tag, must be TPM_ST_CREATION (0x8021) */
+	if (!tpm_buf_read_u16(buf, &offset_r, &val))
+		goto err;
+	if (val != TPM2_ST_CREATION || offset_r > param_len)
+		goto err_inval;
+
+	/* hierarchy */
+	if (!tpm_buf_read_u32(buf, &offset_r, &val32))
+		goto err;
+	if (val32 != hierarchy || offset_r > param_len)
+		goto err_inval;
+
+	/* the ticket digest HMAC (might not be sha256) */
+	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+		goto err;
+	offset_r += len;
+	if (offset_r > param_len)
+		goto err_inval;
+
+	/*
+	 * finally we have the name, which is a sha256 digest plus a 2
+	 * byte algorithm type
+	 */
+	if (!tpm_buf_read_u16(buf, &offset_r, &len))
+		goto err;
+	if (offset_r + len != param_len + 8 || len != sizeof(resp_name))
+		goto err_inval;
+	if (offset_r + len > tpm_buf_length(buf))
+		goto err;
+
+	if (memcmp(resp_name, &buf->data[offset_r], sizeof(resp_name)) != 0) {
+		dev_err(&chip->dev, "primary key name comparison failed\n");
+		goto err_inval;
+	}
+
+#ifdef CONFIG_TCG_TPM2_HMAC
+	if (name == chip->null_key_name) {
+		memcpy(chip->null_ec_key_x, ec_x, EC_PT_SZ);
+		memcpy(chip->null_ec_key_y, ec_y, EC_PT_SZ);
+	} else if (memcmp(chip->null_key_name, resp_name, sizeof(resp_name)) != 0) {
+		dev_err(&chip->dev, "NULL Seed name comparison failed\n");
+		goto err_inval;
+	}
+#endif
+
+	if (name)
+		memcpy(name, resp_name, sizeof(resp_name));
+
+	if (handle)
+		*handle = keyhandle;
+	else
+		tpm2_flush_context(chip, keyhandle);
+
+	return 0;
+
+err_inval:
+	rc = -EINVAL;
+err:
+	tpm2_flush_context(chip, keyhandle);
+	return rc;
+}
+
+/**
+ * tpm2_create_primary() - create a primary key using a fixed P-256 template
+ *
+ * @chip:      the TPM chip to create under
+ * @hierarchy: The hierarchy handle to create under
+ * @handle:    Optional output for the transient handle
+ * @name:      Optional output buffer of at least %TPM2_NULL_NAME_SIZE bytes
+ *
+ * The caller must flush the returned handle with tpm2_flush_context().
+ * If @handle is NULL the handle is flushed internally.
+ *
+ * Context: Sleepable context with chip operations held via tpm_try_get_ops().
+ *
+ * For platforms that might not have a persistent primary, this can be
+ * used to create one quickly on the fly (it uses Elliptic Curve not
+ * RSA, so even slow TPMs can create one fast).  The template uses the
+ * TCG mandated H one for non-endorsement ECC primaries, i.e. P-256
+ * elliptic curve (the only current one all TPM2s are required to
+ * have) a sha256 name hash and no policy.
+ *
+ * Return:
+ * * 0		- OK
+ * * -errno	- A system error
+ * * TPM_RC	- A TPM error
+ */
+int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy, u32 *handle, u8 *name)
+{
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
+		struct {
+			__be16 size;
+		} __packed outside_info;
+		struct {
+			__be32 count;
+		} __packed creation_pcr;
+	} __packed body = {
+		.in_sensitive.size = cpu_to_be16(sizeof(body.in_sensitive.sensitive)),
+		.in_public.size = cpu_to_be16(sizeof(body.in_public.public_area)),
+		.in_public.public_area = {
+			.object_type = cpu_to_be16(TCG_ALG_ECC),
+			.name_alg = cpu_to_be16(TCG_ALG_SHA256),
+			.object_attributes = cpu_to_be32(TPM2_OA_NULL_KEY),
+			.parameters = {
+				.symmetric = {
+					.algorithm = cpu_to_be16(TCG_ALG_AES),
+					.key_bits = cpu_to_be16(AES_KEYSIZE_128 * BITS_PER_BYTE),
+					.mode = cpu_to_be16(TCG_ALG_CFB),
+				},
+				.scheme = cpu_to_be16(TCG_ALG_NULL),
+				.curve_id = cpu_to_be16(TPM2_ECC_NIST_P256),
+				.kdf = cpu_to_be16(TCG_ALG_NULL),
+			},
+		},
+	};
+	static_assert(sizeof(body) == 40);
+	struct tpm_buf *buf = tpm_chip_buf(chip);
+	int rc;
+
+	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, TPM2_CC_CREATE_PRIMARY);
+
+	/* primary handle */
+	tpm_buf_append_u32(buf, hierarchy);
+	tpm_buf_append_empty_auth(buf, TPM2_RS_PW);
+	tpm_buf_append(buf, (const u8 *)&body, sizeof(body));
+
+	rc = tpm_transmit_cmd(chip, 0, "TPM2_CreatePrimary");
+
+	if (rc == TPM2_RC_SUCCESS)
+		rc = tpm2_parse_create_primary(chip, buf, handle, hierarchy,
+					       name);
+
+	return rc;
+}
+EXPORT_SYMBOL_GPL(tpm2_create_primary);
diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index dfb1590ef0f2..45a3157eb1d0 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -288,9 +288,6 @@ EXPORT_SYMBOL_GPL(tpm_buf_append_hmac_session);
 
 #ifdef CONFIG_TCG_TPM2_HMAC
 
-static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
-			       u32 *handle, u8 *name);
-
 /*
  * assume hash sha256 and nonces u, v of size SHA256_DIGEST_SIZE but
  * otherwise standard tpm2_KDFa.  Note output is in bytes not bits.
@@ -986,344 +983,12 @@ int tpm2_start_auth_session(struct tpm_chip *chip)
 }
 EXPORT_SYMBOL(tpm2_start_auth_session);
 
-/*
- * A mask containing the object attributes for the kernel held null primary key
- * used in HMAC encryption. For more information on specific attributes look up
- * to "8.3 TPMA_OBJECT (Object Attributes)".
- */
-#define TPM2_OA_NULL_KEY ( \
-	TPM2_OA_NO_DA | \
-	TPM2_OA_FIXED_TPM | \
-	TPM2_OA_FIXED_PARENT | \
-	TPM2_OA_SENSITIVE_DATA_ORIGIN |	\
-	TPM2_OA_USER_WITH_AUTH | \
-	TPM2_OA_DECRYPT | \
-	TPM2_OA_RESTRICTED)
-
-/**
- * tpm2_parse_create_primary() - parse the data returned from TPM_CC_CREATE_PRIMARY
- *
- * @chip:	The TPM the primary was created under
- * @buf:	The response buffer from the chip
- * @handle:	pointer to be filled in with the return handle of the primary
- * @hierarchy:	The hierarchy the primary was created for
- * @name:	pointer to be filled in with the primary key name
- *
- * Return:
- * * 0		- OK
- * * -errno	- A system error
- * * TPM_RC	- A TPM error
- */
-static int tpm2_parse_create_primary(struct tpm_chip *chip, struct tpm_buf *buf,
-				     u32 *handle, u32 hierarchy, u8 *name)
-{
-	struct tpm_header *head = (struct tpm_header *)buf->data;
-	off_t offset_r = TPM_HEADER_SIZE, offset_t;
-	u32 total_len = be32_to_cpu(head->length);
-	u8 resp_name[TPM2_NULL_NAME_SIZE];
-	u32 val32, param_len, keyhandle;
-	const u8 *ec_x, *ec_y;
-	int rc = -EIO;
-	u16 val, len;
-
-	if (!tpm_buf_read_u32(buf, &offset_r, &keyhandle))
-		return -EIO;
-
-	if (!tpm_buf_read_u32(buf, &offset_r, &param_len))
-		goto err;
-	if (total_len < TPM_HEADER_SIZE + 8 ||
-	    param_len > total_len - TPM_HEADER_SIZE - 8)
-		goto err_inval;
-
-	/*
-	 * param_len doesn't include the header, but all the other
-	 * lengths and offsets do, so add it to parm len to make
-	 * the comparisons easier
-	 */
-	param_len += TPM_HEADER_SIZE;
-
-	if (!tpm_buf_read_u16(buf, &offset_r, &len))
-		goto err;
-	offset_t = offset_r;
-	offset_r += len;
-	if (offset_r > param_len || offset_r > tpm_buf_length(buf))
-		goto err_inval;
-
-	/*
-	 * Now we have the public area, compute the name of the object.
-	 */
-	put_unaligned_be16(TCG_ALG_SHA256, resp_name);
-	sha256(&buf->data[offset_t], len, resp_name + 2);
-
-	/* validate the public key */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-
-	/* key type (must be what we asked for) */
-	if (val != TCG_ALG_ECC)
-		goto err_inval;
-
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-
-	/* name algorithm */
-	if (val != TCG_ALG_SHA256)
-		goto err_inval;
-
-	if (!tpm_buf_read_u32(buf, &offset_t, &val32))
-		goto err;
-
-	/* object properties */
-	if (val32 != TPM2_OA_NULL_KEY)
-		goto err_inval;
-
-	/* auth policy (empty) */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-	if (val != 0)
-		goto err_inval;
-
-	/* symmetric key parameters */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-	if (val != TCG_ALG_AES)
-		goto err_inval;
-
-	/* symmetric key length */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-	if (val != AES_KEY_BITS)
-		goto err_inval;
-
-	/* symmetric encryption scheme */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-	if (val != TCG_ALG_CFB)
-		goto err_inval;
-
-	/* signing scheme */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-	if (val != TCG_ALG_NULL)
-		goto err_inval;
-
-	/* ECC Curve */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-	if (val != TPM2_ECC_NIST_P256)
-		goto err_inval;
-
-	/* KDF Scheme */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-	if (val != TCG_ALG_NULL)
-		goto err_inval;
-
-	/* extract public key (x and y points) */
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-	if (val != EC_PT_SZ || offset_t + val > offset_r)
-		goto err_inval;
-	ec_x = &buf->data[offset_t];
-	offset_t += val;
-
-	if (!tpm_buf_read_u16(buf, &offset_t, &val))
-		goto err;
-	if (val != EC_PT_SZ || offset_t + val > offset_r)
-		goto err_inval;
-	ec_y = &buf->data[offset_t];
-	offset_t += val;
-
-	/* should have exactly consumed the TPM2B public structure */
-	if (offset_t != offset_r)
-		goto err_inval;
-
-	/* creation data (skip) */
-	if (!tpm_buf_read_u16(buf, &offset_r, &len))
-		goto err;
-	offset_r += len;
-	if (offset_r > param_len)
-		goto err_inval;
-
-	/* creation digest (must be sha256) */
-	if (!tpm_buf_read_u16(buf, &offset_r, &len))
-		goto err;
-	offset_r += len;
-	if (len != SHA256_DIGEST_SIZE || offset_r > param_len)
-		goto err_inval;
-
-	/* TPMT_TK_CREATION follows */
-	/* tag, must be TPM_ST_CREATION (0x8021) */
-	if (!tpm_buf_read_u16(buf, &offset_r, &val))
-		goto err;
-	if (val != TPM2_ST_CREATION || offset_r > param_len)
-		goto err_inval;
-
-	/* hierarchy */
-	if (!tpm_buf_read_u32(buf, &offset_r, &val32))
-		goto err;
-	if (val32 != hierarchy || offset_r > param_len)
-		goto err_inval;
-
-	/* the ticket digest HMAC (might not be sha256) */
-	if (!tpm_buf_read_u16(buf, &offset_r, &len))
-		goto err;
-	offset_r += len;
-	if (offset_r > param_len)
-		goto err_inval;
-
-	/*
-	 * finally we have the name, which is a sha256 digest plus a 2
-	 * byte algorithm type
-	 */
-	if (!tpm_buf_read_u16(buf, &offset_r, &len))
-		goto err;
-	if (offset_r + len != param_len + 8 || len != sizeof(resp_name))
-		goto err_inval;
-	if (offset_r + len > tpm_buf_length(buf))
-		goto err;
-
-	if (memcmp(resp_name, &buf->data[offset_r], sizeof(resp_name)) != 0) {
-		dev_err(&chip->dev, "primary key name comparison failed\n");
-		goto err_inval;
-	}
-
-	if (name == chip->null_key_name) {
-		memcpy(chip->null_ec_key_x, ec_x, EC_PT_SZ);
-		memcpy(chip->null_ec_key_y, ec_y, EC_PT_SZ);
-	} else if (memcmp(chip->null_key_name, resp_name, sizeof(resp_name)) != 0) {
-		dev_err(&chip->dev, "NULL Seed name comparison failed\n");
-		goto err_inval;
-	}
-
-	if (name)
-		memcpy(name, resp_name, sizeof(resp_name));
-
-	if (handle)
-		*handle = keyhandle;
-	else
-		tpm2_flush_context(chip, keyhandle);
-
-	return 0;
-
-err_inval:
-	rc = -EINVAL;
-err:
-	tpm2_flush_context(chip, keyhandle);
-	return rc;
-}
-
-/**
- * tpm2_create_primary() - create a primary key using a fixed P-256 template
- *
- * @chip:      the TPM chip to create under
- * @hierarchy: The hierarchy handle to create under
- * @handle:    The returned volatile handle on success
- * @name:      The name of the returned key
- *
- * For platforms that might not have a persistent primary, this can be
- * used to create one quickly on the fly (it uses Elliptic Curve not
- * RSA, so even slow TPMs can create one fast).  The template uses the
- * TCG mandated H one for non-endorsement ECC primaries, i.e. P-256
- * elliptic curve (the only current one all TPM2s are required to
- * have) a sha256 name hash and no policy.
- *
- * Return:
- * * 0		- OK
- * * -errno	- A system error
- * * TPM_RC	- A TPM error
- */
-static int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy,
-			       u32 *handle, u8 *name)
-{
-	/*
-	 * User space must be able to recreate and certify the NULL primary.
-	 * Follow TCG TPM v2.0 Provisioning Guidance for the SRK ECC key H
-	 * template (H has zero size unique points).
-	 */
-	static const struct {
-		struct {
-			__be16 size;
-			struct {
-				__be16 user_auth_size;
-				__be16 data_size;
-			} __packed sensitive;
-		} __packed in_sensitive;
-		struct {
-			__be16 size;
-			struct {
-				__be16 object_type;
-				__be16 name_alg;
-				__be32 object_attributes;
-				__be16 auth_policy_size;
-				struct {
-					struct {
-						__be16 algorithm;
-						__be16 key_bits;
-						__be16 mode;
-					} __packed symmetric;
-					__be16 scheme;
-					__be16 curve_id;
-					__be16 kdf;
-				} __packed parameters;
-				struct {
-					__be16 x_size;
-					__be16 y_size;
-				} __packed unique;
-			} __packed public_area;
-		} __packed in_public;
-		struct {
-			__be16 size;
-		} __packed outside_info;
-		struct {
-			__be32 count;
-		} __packed creation_pcr;
-	} __packed body = {
-		.in_sensitive.size = cpu_to_be16(sizeof(body.in_sensitive.sensitive)),
-		.in_public.size = cpu_to_be16(sizeof(body.in_public.public_area)),
-		.in_public.public_area = {
-			.object_type = cpu_to_be16(TCG_ALG_ECC),
-			.name_alg = cpu_to_be16(TCG_ALG_SHA256),
-			.object_attributes = cpu_to_be32(TPM2_OA_NULL_KEY),
-			.parameters = {
-				.symmetric = {
-					.algorithm = cpu_to_be16(TCG_ALG_AES),
-					.key_bits = cpu_to_be16(AES_KEY_BITS),
-					.mode = cpu_to_be16(TCG_ALG_CFB),
-				},
-				.scheme = cpu_to_be16(TCG_ALG_NULL),
-				.curve_id = cpu_to_be16(TPM2_ECC_NIST_P256),
-				.kdf = cpu_to_be16(TCG_ALG_NULL),
-			},
-		},
-	};
-	static_assert(sizeof(body) == 40);
-	struct tpm_buf *buf = tpm_chip_buf(chip);
-	int rc;
-
-	tpm_buf_init(buf, TPM_BUFSIZE, TPM2_ST_SESSIONS, TPM2_CC_CREATE_PRIMARY);
-
-	/* primary handle */
-	tpm_buf_append_u32(buf, hierarchy);
-	tpm_buf_append_empty_auth(buf, TPM2_RS_PW);
-	tpm_buf_append(buf, (const u8 *)&body, sizeof(body));
-
-	rc = tpm_transmit_cmd(chip, 0, "TPM2_CreatePrimary");
-
-	if (rc == TPM2_RC_SUCCESS)
-		rc = tpm2_parse_create_primary(chip, buf, handle, hierarchy,
-					       name);
-
-	return rc;
-}
-
 static int tpm2_create_null_primary(struct tpm_chip *chip)
 {
 	u32 null_key;
 	int rc;
 
-	rc = tpm2_create_primary(chip, TPM2_RH_NULL, &null_key,
-				 chip->null_key_name);
+	rc = tpm2_create_primary(chip, TPM2_RH_NULL, &null_key, chip->null_key_name);
 
 	if (rc == TPM2_RC_SUCCESS) {
 		unsigned int offset = 0; /* dummy offset for null key context */
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index c5982e12ced8..93dd1770f32b 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -256,6 +256,7 @@ extern int tpm_get_random(struct tpm_chip *chip, u8 *data, size_t max);
 extern struct tpm_chip *tpm_default_chip(void);
 void tpm2_flush_context(struct tpm_chip *chip, u32 handle);
 int tpm2_find_hash_alg(unsigned int crypto_id);
+int tpm2_create_primary(struct tpm_chip *chip, u32 hierarchy, u32 *handle, u8 *name);
 #else
 static inline int tpm_is_tpm2(struct tpm_chip *chip)
 {
-- 
2.47.3

