Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454901;
	b=MmLoH/6ZM0uga/ztjGFslhpWyQAe+HJkSuilw3F4pbyFZZd29e24iaSHt4xdLxG6Lb1O
	 Iuvayk027dOfOg3m3uoKLtwJgQeS6Rr0/zmmYfiygGM6Vh9OLn9mNySi+OK1oWgfBGm8N
	 3fAZndHy1Mzo9reMFfHkoTYpb5RY6peHRVma3FwzH+pq3gwrBmsVHbLpjSgQZngD5ok1X
	 RzrFIH9GwH/x0kw6PnKxZMALe1MbsBar24HX9c5dSGhu5uPkr0iPF3eimpPQQasOt6FTt
	 JWESqS4z7qTp6Wzf6nUd7kky9m3AC0O+sNs4chI6icj2GWVDogLVHLqN2SWUQ+asd5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454901;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eamZh1FJlkOoyvFzIt+CsWbA/GEndFVBdYsJPk5WmEc=;
	b=shbzs2AK0S0HXMghg/jIyKPwFdyCB/4WLr/LrkTLFrdSyQ/3AqzOmaunIP7RS3mQR5Po
	 vbDInzc5L0AMh6pGvkL/evaVEJEhMe4pHx/0AvZfgJxzy9/QMmtc4Qj+t2I8qM0bOuaX3
	 5fq0BaOP5S+Dae0ZpKSDqw4SBzgbIwjl987mnyGJ0gnAk9q5XdZxI8lshQATK/2XFc2Me
	 I4CuPqpGEoh7aVh+SceN/BxkJbnoNvFpod4xsmD2Q7RjJpAO+nVTkDHwr0D7vmLJhg3x+
	 NQN06iUc5z0LsgrIeHdhtsPJQtbRmDfP2lNSGIsDh/zX//+JWPnNAAMXss/XsVzAmlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biYpHYIz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 12F75606A69F;
	Wed, 16 Dec 2026 21:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biYpHYIz
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CDB641F01562;
	Wed, 16 Dec 2026 21:01:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454900;
	bh=eamZh1FJlkOoyvFzIt+CsWbA/GEndFVBdYsJPk5WmEc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=biYpHYIzUgJ+T5Q5SclzUF9bawhOZgmPvXneBIJdGpcsmp8u8uZp0QBVD+60bBBS2
	 WL1djxpgZMTmHJ7ppPhY3CFr/n8B5sNOPFaAc9AceZB9Xhx9Cnmnce/nOCg5ccOziu
	 gJYiGxl3EGmuaSKRii1bSfSEBNmb3TuSNUlg00caPxckYRDLEzF1xaZ+81AnXvaZ0h
	 q3ZUWRk/oRrOz6MaNf7pM2wXpIeAM72sms7/uupytvTb2uif9Mn7PAJHpFriQGidg3
	 zKTmaJMikhOAd10+EM8G8W/yHWKc8FVaOfHDyOLXxNDwox1ENIV5pVgc0E0LhmQOMH
	 Bu6bAPn+0UNdQ==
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
	Sumit Garg <sumit.garg@kernel.org>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH v3 05/37] tpm: Copy only modified data in tpm2_save_space()
Date: Wed, 16 Dec 2026 23:00:39 +0200
Message-ID: <20261216210111.2704474-6-jarkko@kernel.org>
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

tpm2_prepare_space() and tpm2_commit_space() copy both 16 KiB buffers even
when only a few contexts are in use.

Load contexts directly from the per-file buffers. Once both save loops
succeed, use the final offsets from tpm2_save_context() to copy back only
the bytes written to chip->work_space.

Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Cc: linux-integrity@vger.kernel.org
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm2-space.c | 37 ++++++++++++++++-------------------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index 947731e14386..f2454a871917 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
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

