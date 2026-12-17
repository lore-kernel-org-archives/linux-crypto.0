Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551496;
	b=YwQpcy7YaPIDhgiAYJuTG1YU8axIQcQoyacFjLdrJrHWMy0caxXJRZXVPMnDlkxbVEfX
	 5iQV7c4dddrD5wLj1JC16NO3Qhq62M8OglVx4ty0emdRaQD91gxnnAJ7wIGz5lTg7ItvT
	 NWEZI9HyVamCiFW3oocMJN1w/MlU5GFKHpM9jQLWtwnR4XVljqONUyBAZn7x2dw/DuEyS
	 btbUgAgMYsEY4B6cExpOYnwH/0ddmvZVgp+TUmrFBhQnSq2pyXWv/cV2eq5XC218RXAQ2
	 T7pO53Tbssz1HWAHk/e4KHHeTB7ohp+WmNAQPFq4g31VEdMcKdVkHAuqY8FOP7l9mUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6SlZVMI2bUhfALl8XH367EGk/toH9jqC/OyrXNNB7p4=;
	b=yvFbvSL4RTBwV/vNGNhlRwmV8JrtbkxTKloT+cpFudEM0QDn6tqbbibGNnvhzcHSazXm
	 emJ4BxjZCEdk+7vwQXniCIHkeyRnaEik7U9Tl7rNmrJYx3RGUMxK2F+pg3zD6ys0DGu1G
	 kkuyBnTf6CB/kxlh6hVSi/G6zLkmFnX6SlQ0duYGlctZLU/Lj/Z0GzfrKCk17tnIFgFh9
	 K9CRVFuBpfzhEDE393wTTNb1Alh6HovdR0CIVla96X7RQfBAVgnp/yu2gr6nznnVyh2NA
	 5msX/7ngIP9gIXeIrlBWtBvkBf4gKBqo1Om1Rfc07aYDXkhhBGW6fAUr0F+MuVVCOkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iQriU/W0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 14AE1606A33D;
	Thu, 17 Dec 2026 23:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQriU/W0
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 05B781F000DA;
	Thu, 17 Dec 2026 23:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551495;
	bh=6SlZVMI2bUhfALl8XH367EGk/toH9jqC/OyrXNNB7p4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iQriU/W01A1sWwJRyapfkZq0gSAFEuD+wuE1XVKIlsmdE5i9ENX2mjuUbFHq+bMFS
	 imGfGHkkw31Ri6HyT1RhBfLnWS6EAcwUycA12U00PGhRS9d1PsviY2nBcGluwl6V3o
	 DCJQzPbMbltDtmLfynlBRy5QKDGV2ox1mU+TXr4czqEqT3EmCCvb2Zn9JmqQ2J6P/6
	 mrs/mOFNrRoRC/izye99aZQs+pT51bhCZtC3sfsktatLgJYMWrqJFs3sUakuSGjBr6
	 DWOgKsNr9m4GwwrwhJJQ+2p7r9DxmhepeNNsTqfAjXZNIM/YhY5OV6ksG62jYQ/UZM
	 l2TOscCuutlug==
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
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH v5 05/38] tpm: Copy only modified data in tpm2_save_space()
Date: Fri, 18 Dec 2026 01:50:33 +0200
Message-ID: <20261217235106.2732079-6-jarkko@kernel.org>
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

Even a single live context costs two 16 KiB buffer copies in each
direction. Load directly from the per-file buffers. After saving both
objects and sessions, copy back only the bytes written to the workspace.

Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Cc: linux-integrity@vger.kernel.org
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm.h        |  2 +-
 drivers/char/tpm/tpm2-space.c | 43 ++++++++++++++++-------------------
 2 files changed, 21 insertions(+), 24 deletions(-)

diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index 212ca2410c93..a86d0f14bc63 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -135,7 +135,7 @@ int tpm_devs_add(struct tpm_chip *chip);
 void tpm_devs_remove(struct tpm_chip *chip);
 int tpm2_save_context(struct tpm_chip *chip, u32 handle, u8 *buf,
 		      unsigned int buf_size, unsigned int *offset);
-int tpm2_load_context(struct tpm_chip *chip, u8 *buf,
+int tpm2_load_context(struct tpm_chip *chip, const u8 *buf,
 		      unsigned int *offset, u32 *handle);
 
 void tpm_bios_log_setup(struct tpm_chip *chip);
diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index 2fe9049f5428..11312a3ac4ad 100644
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
 
@@ -158,7 +158,7 @@ void tpm2_flush_space(struct tpm_chip *chip)
 	tpm2_flush_sessions(chip, space);
 }
 
-static int tpm2_load_space(struct tpm_chip *chip)
+static int tpm2_load_space(struct tpm_chip *chip, const struct tpm_space *src)
 {
 	struct tpm_space *space = &chip->work_space;
 	unsigned int offset;
@@ -175,7 +175,7 @@ static int tpm2_load_space(struct tpm_chip *chip)
 			return -EFAULT;
 		}
 
-		rc = tpm2_load_context(chip, space->context_buf, &offset,
+		rc = tpm2_load_context(chip, src->context_buf, &offset,
 				       &space->context_tbl[i]);
 		if (rc)
 			return rc;
@@ -187,8 +187,7 @@ static int tpm2_load_space(struct tpm_chip *chip)
 		if (!space->session_tbl[i])
 			continue;
 
-		rc = tpm2_load_context(chip, space->session_buf,
-				       &offset, &handle);
+		rc = tpm2_load_context(chip, src->session_buf, &offset, &handle);
 		if (rc == -ENOENT) {
 			/* load failed, just forget session */
 			space->session_tbl[i] = 0;
@@ -293,12 +292,8 @@ int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
 	       sizeof(space->context_tbl));
 	memcpy(&chip->work_space.session_tbl, &space->session_tbl,
 	       sizeof(space->session_tbl));
-	memcpy(chip->work_space.context_buf, space->context_buf,
-	       space->buf_size);
-	memcpy(chip->work_space.session_buf, space->session_buf,
-	       space->buf_size);
 
-	rc = tpm2_load_space(chip);
+	rc = tpm2_load_space(chip, space);
 	if (rc) {
 		tpm2_flush_space(chip);
 		return rc;
@@ -459,20 +454,21 @@ static int tpm2_map_response_body(struct tpm_chip *chip, u8 *rsp, size_t len)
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
@@ -483,13 +479,13 @@ static int tpm2_save_space(struct tpm_chip *chip)
 		space->context_tbl[i] = ~0;
 	}
 
-	for (i = 0, offset = 0; i < ARRAY_SIZE(space->session_tbl); i++) {
+	for (i = 0; i < ARRAY_SIZE(space->session_tbl); i++) {
 		if (!space->session_tbl[i])
 			continue;
 
 		rc = tpm2_save_context(chip, space->session_tbl[i],
 				       space->session_buf, space->buf_size,
-				       &offset);
+				       &session_size);
 		if (rc == -ENOENT) {
 			/* handle error saving session, just forget it */
 			space->session_tbl[i] = 0;
@@ -499,6 +495,11 @@ static int tpm2_save_space(struct tpm_chip *chip)
 		}
 	}
 
+	if (context_size)
+		memcpy(dst->context_buf, space->context_buf, context_size);
+	if (session_size)
+		memcpy(dst->session_buf, space->session_buf, session_size);
+
 	return 0;
 }
 
@@ -523,7 +524,7 @@ int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space,
 		goto out;
 	}
 
-	rc = tpm2_save_space(chip);
+	rc = tpm2_save_space(chip, space);
 	if (rc) {
 		tpm2_flush_space(chip);
 		goto out;
@@ -535,10 +536,6 @@ int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space,
 	       sizeof(space->context_tbl));
 	memcpy(&space->session_tbl, &chip->work_space.session_tbl,
 	       sizeof(space->session_tbl));
-	memcpy(space->context_buf, chip->work_space.context_buf,
-	       space->buf_size);
-	memcpy(space->session_buf, chip->work_space.session_buf,
-	       space->buf_size);
 
 	return 0;
 out:
-- 
2.47.3

