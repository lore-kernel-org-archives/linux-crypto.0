Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835932;
	b=w+q2Zw+4s4tML5R1wYAIi5IVQm8rVTw4JIpZ7j0Kn7h/58PZ+DVzSRQuAmLCpRyaSFQR
	 1L1bYtg73lFW7Ga/0VIkKwRX2sLjAnrk+WqwqMRZUHfBMAiyeso2GfLQJFAf8ttw6r7ve
	 2Pvymjk84fWH3xRRUXvxgKZLZ0cpRfBsvBjNDdWVOxzlWAH86Wol/wxfWFaVO+dZPrh4m
	 LgbB1lI5ipW2CJCgU38P7RlgW/iBydWriGO3/VpilA95qcwLcZ2xhRUpZ9wSTINwdLMQx
	 bXjDjdrXBqwPqFN2fXdarWsEnAV7/gESh7Och9kfQcctVoN1qmrHFZiB+h5m/G+EFIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cL4+QE8EGJAUfXeA2KIrH0BVyY2aAr/4gELbUWGQGrc=;
	b=zGECBi6Lpx1kpVWghr26qPi9eGwaUCFny8JCox9mdnJC9Hf6b5Xozvgsh/KJk6vdCpeC
	 MK4sdfSLJiOBtM0eMi283G9t/vYU8Ko2kwLw7yFDgNixpKsMN9fXdf4qrWEVLOYXlcsf6
	 iqk5aec4JLXwrgomDhvhTBoL0amKLs0BvwsVQMg9YtDaxCsMiz4V3fcWGl91sLaGuYI+O
	 i+mLMNE1vyWiIBL10tFS5mCpCpRZPyqQDTd/vSZUhIz2zzUTdg+vWhnaMSh3Q+Q6sbYzO
	 CgkoqAhqc1HLljc1G7LhdDbR/+6LMaFJUzyHGHgMx7GRuAzMBGRVsBUlIe7bRsSy6mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I82gzNMD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4A0F0606A334;
	Mon, 21 Dec 2026 06:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I82gzNMD
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 42AC81F000E4;
	Mon, 21 Dec 2026 06:52:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835931;
	bh=cL4+QE8EGJAUfXeA2KIrH0BVyY2aAr/4gELbUWGQGrc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I82gzNMDlM3KaBffCuwyiwaTOTx+EKerDnPxg0Es0GC0knBgrJ1K91OWMwxlR6aA+
	 Lxn4gY25yFYvRe9RMDrl+YpIq4oz7C+WVgehzrt0RQpamZWgWY0UQxqf0i/fZE9yH1
	 sn6PaOEivIimdVIP+IWb8TBmetXFpigNRnxRxwTlrT+84U9t4KTOAT6akVsJYj7JBy
	 4uTS8cy5xiuwn5aXQlur8HELtIrODHEY/PNuZPpuW87jfN5qIckHKIzWQV/vt4i2Fz
	 XWWm9Hic/7ey6MPvyznyFrdSViyT5HPMQlzDuCuxHdyzcpbc0QWNdardmQ6pY3GDTZ
	 PqE7Q+8tobQCQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org,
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
Subject: [PATCH v3 02/15] tpm: Copy only modified data in tpm2_save_space()
Date: Mon, 21 Dec 2026 08:51:36 +0200
Message-ID: <20261221065150.3010904-3-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221065150.3010904-1-jarkko@kernel.org>
References: <20261221065150.3010904-1-jarkko@kernel.org>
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

Even a single live context costs two 16 KiB buffer copies in each
direction. Load directly from the per-file buffers. After saving both
objects and sessions, copy back only the bytes written to the workspace.

Skip the saved context of a missing session before loading the next
one. Leave error cleanup to tpm2_prepare_space() and tpm2_commit_space()
so that the same handles are not flushed twice.

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm.h        |   6 +-
 drivers/char/tpm/tpm2-space.c | 115 +++++++++++++++-------------------
 2 files changed, 54 insertions(+), 67 deletions(-)

diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 2e74efbc652e..15e8da519a3f 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -133,15 +133,15 @@ static inline unsigned int tpm2_cmd_handles(u32 attrs)
 int tpm2_init_space(struct tpm_space *space, unsigned int buf_size);
 void tpm2_del_space(struct tpm_chip *chip, struct tpm_space *space);
 void tpm2_flush_space(struct tpm_chip *chip);
-int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
-		       size_t cmdsiz);
+int tpm2_prepare_space(struct tpm_chip *chip, const struct tpm_space *space,
+		       u8 *cmd, size_t cmdsiz);
 int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space, void *buf,
 		      size_t *bufsiz);
 int tpm_devs_add(struct tpm_chip *chip);
 void tpm_devs_remove(struct tpm_chip *chip);
 int tpm2_save_context(struct tpm_chip *chip, u32 handle, u8 *buf,
 		      unsigned int buf_size, unsigned int *offset);
-int tpm2_load_context(struct tpm_chip *chip, u8 *buf,
+int tpm2_load_context(struct tpm_chip *chip, const u8 *buf,
 		      unsigned int *offset, u32 *handle);
 
 void tpm_bios_log_setup(struct tpm_chip *chip);
diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index 8985d44f3f7d..c624208f4a1f 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -55,10 +55,10 @@ void tpm2_del_space(struct tpm_chip *chip, struct tpm_space *space)
 	kfree(space->session_buf);
 }
 
-int tpm2_load_context(struct tpm_chip *chip, u8 *buf,
+int tpm2_load_context(struct tpm_chip *chip, const u8 *buf,
 		      unsigned int *offset, u32 *handle)
 {
-	struct tpm2_context *ctx;
+	const struct tpm2_context *ctx;
 	unsigned int body_size;
 	int rc;
 
@@ -69,7 +69,7 @@ int tpm2_load_context(struct tpm_chip *chip, u8 *buf,
 	tpm_buf_init(tbuf, TPM_BUFSIZE);
 	tpm_buf_reset(tbuf, TPM2_ST_NO_SESSIONS, TPM2_CC_CONTEXT_LOAD);
 
-	ctx = (struct tpm2_context *)&buf[*offset];
+	ctx = (const struct tpm2_context *)&buf[*offset];
 	body_size = sizeof(*ctx) + be16_to_cpu(ctx->blob_size);
 	tpm_buf_append(tbuf, &buf[*offset], body_size);
 
@@ -91,6 +91,7 @@ int tpm2_load_context(struct tpm_chip *chip, u8 *buf,
 		 * flushed outside the space
 		 */
 		*handle = 0;
+		*offset += body_size;
 		return -ENOENT;
 	} else if (tpm2_rc_value(rc) == TPM2_RC_INTEGRITY) {
 		return -EINVAL;
@@ -148,9 +149,6 @@ void tpm2_flush_space(struct tpm_chip *chip)
 	struct tpm_space *space = &chip->work_space;
 	int i;
 
-	if (!space)
-		return;
-
 	for (i = 0; i < ARRAY_SIZE(space->context_tbl); i++)
 		if (space->context_tbl[i] && ~space->context_tbl[i])
 			tpm2_flush_context(chip, space->context_tbl[i]);
@@ -158,7 +156,7 @@ void tpm2_flush_space(struct tpm_chip *chip)
 	tpm2_flush_sessions(chip, space);
 }
 
-static int tpm2_load_space(struct tpm_chip *chip)
+static int tpm2_load_space(struct tpm_chip *chip, const struct tpm_space *src)
 {
 	struct tpm_space *space = &chip->work_space;
 	unsigned int offset;
@@ -175,7 +173,7 @@ static int tpm2_load_space(struct tpm_chip *chip)
 			return -EFAULT;
 		}
 
-		rc = tpm2_load_context(chip, space->context_buf, &offset,
+		rc = tpm2_load_context(chip, src->context_buf, &offset,
 				       &space->context_tbl[i]);
 		if (rc)
 			return rc;
@@ -187,18 +185,16 @@ static int tpm2_load_space(struct tpm_chip *chip)
 		if (!space->session_tbl[i])
 			continue;
 
-		rc = tpm2_load_context(chip, space->session_buf,
-				       &offset, &handle);
+		rc = tpm2_load_context(chip, src->session_buf, &offset, &handle);
 		if (rc == -ENOENT) {
-			/* load failed, just forget session */
 			space->session_tbl[i] = 0;
-		} else if (rc) {
-			tpm2_flush_space(chip);
-			return rc;
+			continue;
 		}
+		if (rc)
+			return rc;
 		if (handle != space->session_tbl[i]) {
 			dev_warn(&chip->dev, "session restored to wrong handle\n");
-			tpm2_flush_space(chip);
+			space->session_tbl[i] = handle;
 			return -EFAULT;
 		}
 	}
@@ -260,8 +256,8 @@ static int tpm_find_and_validate_cc(struct tpm_chip *chip, const void *cmd,
 	return 0;
 }
 
-int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
-		       size_t cmdsiz)
+int tpm2_prepare_space(struct tpm_chip *chip, const struct tpm_space *space,
+		       u8 *cmd, size_t cmdsiz)
 {
 	u32 attrs;
 	int rc;
@@ -273,29 +269,25 @@ int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
 	if (rc)
 		return rc;
 
-	memcpy(&chip->work_space.context_tbl, &space->context_tbl,
+	memcpy(chip->work_space.context_tbl, space->context_tbl,
 	       sizeof(space->context_tbl));
-	memcpy(&chip->work_space.session_tbl, &space->session_tbl,
+	memcpy(chip->work_space.session_tbl, space->session_tbl,
 	       sizeof(space->session_tbl));
-	memcpy(chip->work_space.context_buf, space->context_buf,
-	       space->buf_size);
-	memcpy(chip->work_space.session_buf, space->session_buf,
-	       space->buf_size);
 
-	rc = tpm2_load_space(chip);
-	if (rc) {
-		tpm2_flush_space(chip);
-		return rc;
-	}
+	rc = tpm2_load_space(chip, space);
+	if (rc)
+		goto err_flush;
 
 	rc = tpm2_map_command(chip, attrs, cmd);
-	if (rc) {
-		tpm2_flush_space(chip);
-		return rc;
-	}
+	if (rc)
+		goto err_flush;
 
 	chip->last_cc_attrs = attrs;
 	return 0;
+
+err_flush:
+	tpm2_flush_space(chip);
+	return rc;
 }
 
 static bool tpm2_add_session(struct tpm_chip *chip, u32 handle)
@@ -422,20 +414,21 @@ static int tpm2_map_response_body(struct tpm_chip *chip, u8 *rsp, size_t len)
 	return 0;
 }
 
-static int tpm2_save_space(struct tpm_chip *chip)
+static int tpm2_save_space(struct tpm_chip *chip, struct tpm_space *dst)
 {
 	struct tpm_space *space = &chip->work_space;
-	unsigned int offset;
+	unsigned int context_size = 0;
+	unsigned int session_size = 0;
 	int i;
 	int rc;
 
-	for (i = 0, offset = 0; i < ARRAY_SIZE(space->context_tbl); i++) {
+	for (i = 0; i < ARRAY_SIZE(space->context_tbl); i++) {
 		if (!(space->context_tbl[i] && ~space->context_tbl[i]))
 			continue;
 
 		rc = tpm2_save_context(chip, space->context_tbl[i],
 				       space->context_buf, space->buf_size,
-				       &offset);
+				       &context_size);
 		if (rc == -ENOENT) {
 			space->context_tbl[i] = 0;
 			continue;
@@ -446,65 +439,59 @@ static int tpm2_save_space(struct tpm_chip *chip)
 		space->context_tbl[i] = ~0;
 	}
 
-	for (i = 0, offset = 0; i < ARRAY_SIZE(space->session_tbl); i++) {
+	for (i = 0; i < ARRAY_SIZE(space->session_tbl); i++) {
 		if (!space->session_tbl[i])
 			continue;
 
 		rc = tpm2_save_context(chip, space->session_tbl[i],
 				       space->session_buf, space->buf_size,
-				       &offset);
-		if (rc == -ENOENT) {
-			/* handle error saving session, just forget it */
+				       &session_size);
+		if (rc == -ENOENT)
 			space->session_tbl[i] = 0;
-		} else if (rc < 0) {
-			tpm2_flush_space(chip);
+		else if (rc)
 			return rc;
-		}
 	}
 
+	if (context_size)
+		memcpy(dst->context_buf, space->context_buf, context_size);
+	if (session_size)
+		memcpy(dst->session_buf, space->session_buf, session_size);
+
 	return 0;
 }
 
 int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space,
 		      void *buf, size_t *bufsiz)
 {
-	struct tpm_header *header = buf;
+	const struct tpm_header *header = buf;
 	int rc;
 
 	if (!space)
 		return 0;
 
 	rc = tpm2_map_response_header(chip, buf);
-	if (rc) {
-		tpm2_flush_space(chip);
-		goto out;
-	}
+	if (rc)
+		goto err_flush;
 
 	rc = tpm2_map_response_body(chip, buf, *bufsiz);
-	if (rc) {
-		tpm2_flush_space(chip);
-		goto out;
-	}
+	if (rc)
+		goto err_flush;
 
-	rc = tpm2_save_space(chip);
-	if (rc) {
-		tpm2_flush_space(chip);
-		goto out;
-	}
+	rc = tpm2_save_space(chip, space);
+	if (rc)
+		goto err_flush;
 
 	*bufsiz = be32_to_cpu(header->length);
 
-	memcpy(&space->context_tbl, &chip->work_space.context_tbl,
+	memcpy(space->context_tbl, chip->work_space.context_tbl,
 	       sizeof(space->context_tbl));
-	memcpy(&space->session_tbl, &chip->work_space.session_tbl,
+	memcpy(space->session_tbl, chip->work_space.session_tbl,
 	       sizeof(space->session_tbl));
-	memcpy(space->context_buf, chip->work_space.context_buf,
-	       space->buf_size);
-	memcpy(space->session_buf, chip->work_space.session_buf,
-	       space->buf_size);
 
 	return 0;
-out:
+
+err_flush:
+	tpm2_flush_space(chip);
 	dev_err(&chip->dev, "%s: error %d\n", __func__, rc);
 	return rc;
 }
-- 
2.47.3

