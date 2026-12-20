Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734354;
	b=p1FGo/KmuL7V1hgAlWqG2bLf4dDM5v4hOlfSfbpsUjierwesQ00Nu3yv8BthAT/UYDIS
	 V5ZbOerdY70cgDY9ESr8NAkIHPfD1SRdBhkYJv3Lu8Kf+NrSJCkBV5+LZIZcNt+a+R8TR
	 PJn+lVaZqT1bFxt34c3kqWw9px86iapKVWLRmARFG5BZFleNVAOJSFU6lFCFtsXoPIchQ
	 9o9haRSYJ2zGUAXYqhpBZcVeBMsff5ppOrfN/6FU2lEnNCwpHszkSDMe0WE0hGmkDwjME
	 7uq/aKHJueT6ZRUUWoEOCJr0Jn7ruNymiuCn+7GCYMakQDUjdKg5jCQMTeqCS2Dl+Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734354;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xWmzqIQIG11nTCkAWY3RQ1IsSXHv7LXEGOHWQUy+5Os=;
	b=juxW4GEoLyVhnwBS868LWvgngALJWKl9EV4nqlMeCW4wEvXZBn7PIaHGqn3ppxktwIVa
	 5S2Iu2HJmIUIE9i9RopRIdElpzcZdscdC3o7p7rRzJDldD55h2f8J/8yaBoXAHgM3BugC
	 UpvddVVm4Kp6c8o+XDcWDUmDNk8uNI+uYBtnSoqHRGApBPcUuIf3HYb+SCIhYinaevHv+
	 2t8Bdgu1dRTLkMAQ3eCt6fYxt0O2iF+7uf9MdRE74713MF8XCrevr7Pp0bGUU4r1FOVEG
	 R8YfuC/a/T9hS8OPwKSZQ9SfuP78Ar9NjEzszW4Izpn0HRW/A0sTmbR+5PIvNrZYsbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=incRzqeG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7DF04606A31A;
	Sun, 20 Dec 2026 02:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=incRzqeG
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CFA081F000E4;
	Sun, 20 Dec 2026 02:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734354;
	bh=xWmzqIQIG11nTCkAWY3RQ1IsSXHv7LXEGOHWQUy+5Os=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=incRzqeG6ZOkA+y1ng3VWmntm7hcuawJ/xKokEbqzVBr4s7igfaxBa66cPtyJPo/e
	 QcyCBYeVPhRyoprwuhTgLoYfwxpFwl4SdnPBL25WUxxVNZ9pZ8rK0qHc9InrIy81LU
	 Y47mpxsYTY1V//ufdDc+NqDt+uEJFVOeQ82O7oMszk1BtdiVbSie3d86099vmIMzLR
	 MOi2dhPlmNuuFnUHwKzniOAuoOKeDOFHg689kgUGNX9FhDOWLwMnLC2JtD8aWYcUZE
	 62CIMJ2x+3s5X3zUsiKHVGauX+SDW34BrOw4TGUeEpX0ZxSql/5DO0Yc0EhuB8kjMp
	 +UAJnkPd+/Xrw==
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
Subject: [PATCH v2 18/25] tpm-buf: Remove sized buffer support
Date: Sun, 20 Dec 2026 04:37:41 +0200
Message-ID: <20261220023749.2382873-19-jarkko@kernel.org>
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

tpm2_create_primary() was the last user of tpm_buf_init_sized() and
now builds its parameters from a static body. Remove the function, the
TPM_BUF_TPM2B flag and the TPM2B branches in tpm_buf_append() and
tpm_buf_append_handle().

Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm-buf.c | 26 ++------------------------
 drivers/char/tpm/tpm.h     |  1 -
 include/linux/tpm_buf.h    |  7 ++-----
 3 files changed, 4 insertions(+), 30 deletions(-)

diff --git a/drivers/char/tpm/tpm-buf.c b/drivers/char/tpm/tpm-buf.c
index 48e2611cf524..47f8e70335ba 100644
--- a/drivers/char/tpm/tpm-buf.c
+++ b/drivers/char/tpm/tpm-buf.c
@@ -38,18 +38,6 @@ void tpm_buf_init(struct tpm_buf *buf, u16 tag, u32 ordinal)
 }
 EXPORT_SYMBOL_GPL(tpm_buf_init);
 
-/**
- * tpm_buf_init_sized() - Initialize a sized buffer
- * @buf:	A &tpm_buf
- */
-void tpm_buf_init_sized(struct tpm_buf *buf)
-{
-	memset(buf, 0, sizeof(*buf));
-	buf->flags = TPM_BUF_TPM2B;
-	buf->length = 2;
-	buf->capacity = sizeof(buf->data);
-}
-
 /**
  * tpm_buf_reset() - Re-initialize a TPM command
  * @buf:	A &tpm_buf
@@ -95,11 +83,7 @@ void tpm_buf_append(struct tpm_buf *buf, const void *new_data, u16 new_length)
 
 	memcpy(&buf->data[buf->length], new_data, new_length);
 	buf->length = total_length;
-
-	if (buf->flags & TPM_BUF_TPM2B)
-		((__be16 *)buf->data)[0] = cpu_to_be16(buf->length - 2);
-	else
-		((struct tpm_header *)buf->data)->length = cpu_to_be32(buf->length);
+	((struct tpm_header *)buf->data)->length = cpu_to_be32(buf->length);
 }
 EXPORT_SYMBOL_GPL(tpm_buf_append);
 
@@ -131,19 +115,13 @@ EXPORT_SYMBOL_GPL(tpm_buf_append_u32);
  * @handle:	a TPM object handle
  *
  * Add a handle to the buffer, and increase the count tracking the number of
- * handles in the command buffer. Works only for command buffers.
+ * handles in the command buffer.
  */
 void tpm_buf_append_handle(struct tpm_buf *buf, u32 handle)
 {
 	if (buf->flags & TPM_BUF_INVALID)
 		return;
 
-	if (buf->flags & TPM_BUF_TPM2B) {
-		WARN(1, "tpm-buf: invalid type: TPM2B\n");
-		buf->flags |= TPM_BUF_INVALID;
-		return;
-	}
-
 	tpm_buf_append_u32(buf, handle);
 	buf->handles++;
 }
diff --git a/drivers/char/tpm/tpm.h b/drivers/char/tpm/tpm.h
index ca91762c2f41..29affad08686 100644
--- a/drivers/char/tpm/tpm.h
+++ b/drivers/char/tpm/tpm.h
@@ -59,7 +59,6 @@ extern const struct file_operations tpmrm_fops;
 extern struct idr dev_nums_idr;
 
 ssize_t tpm_transmit(struct tpm_chip *chip, u8 *buf, size_t bufsiz);
-void tpm_buf_init_sized(struct tpm_buf *buf);
 int tpm_get_timeouts(struct tpm_chip *);
 int tpm_auto_startup(struct tpm_chip *chip);
 void tpm_dev_exit(struct tpm_chip *chip);
diff --git a/include/linux/tpm_buf.h b/include/linux/tpm_buf.h
index 9d0ed29570cc..57d770887b05 100644
--- a/include/linux/tpm_buf.h
+++ b/include/linux/tpm_buf.h
@@ -28,15 +28,12 @@
 #include <linux/types.h>
 
 enum tpm_buf_flags {
-	/* TPM2B format: */
-	TPM_BUF_TPM2B		= BIT(0),
 	/* The buffer is in invalid and unusable state: */
-	TPM_BUF_INVALID		= BIT(1),
+	TPM_BUF_INVALID		= BIT(0),
 };
 
 /*
- * A buffer for constructing and parsing TPM commands, responses and sized
- * (TPM2B) buffers.
+ * A buffer for constructing and parsing TPM commands and responses.
  */
 struct tpm_buf {
 	u8 flags;
-- 
2.47.3

