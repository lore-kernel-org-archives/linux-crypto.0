Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729116;
	b=qMYRsobVVKeDP2XgK4NAS6updSN+e6L0Ew7fdMxSIBlBwW5Z8EVidqas8LYLzC4VekUW
	 IvSAqL5/hFpHsbpmsq+3v7dOEr7Pomv6kpTD6o6VwCVtjaGjZrhMHy5BI8bSKUF2fGs4B
	 OrQO1pOKP2C6BOXU8UZAmvgh/HPjV3S3NWZEkB3QocLHa/vt7wCUa3MaZFZLptyrFQOsR
	 KXZpyDHXWjRuGX6bY6mBb0eKY9ka+dQlufJ2I7c6xD+3F+3efkN9PCyYM8CJw/TU3GsUs
	 6OPJFcYTaRO7bV+rRrnqlOcsSVYcPBDrkgcXfrTTZbe7qBPENyFYyYyJc3AWq8FdoaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729116;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Sm0ApeGeR2gzgkV6TJXBjpk6FMpz+kr/xVTBixt4TFU=;
	b=cVie9zMPm/DJrYvaONfh904iUj/kbdNY6+l4iPSsbT+wk4MfCpoG8UJhhbRMMH0+in3O
	 qN1nKlUogbJ5OAUv2TesTZ6U0pN7pQO/58bUwwxgaSmr/qg/AdUND4CRwVT+4nnN05ivP
	 eVO+y/VvTWEIniFhczbsPp5kOaOxX3NqorBCZbCx38eMWXQEMLgWSGbUmf/IQE7hQfbzc
	 Qm1d6nX3ESMgPq+FkozczokpqTkRjWz3NbGt0fvNdwLDYW+p18yGcxrCX2RrC+j/idAhP
	 bfnUBs+mqJhfTsk28i1+4pydadgwYSGIEl2WNWYqRCBslfMpfDqfAMIj0/nbBjwSXRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+k5H4vE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E06C8606A33D;
	Sun, 20 Dec 2026 01:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+k5H4vE
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id EE36C1F000DC;
	Sun, 20 Dec 2026 01:11:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729115;
	bh=Sm0ApeGeR2gzgkV6TJXBjpk6FMpz+kr/xVTBixt4TFU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G+k5H4vE2al+by7RHiuNrR1++IvhisD7CNn9lZicR5KqrR64z9+0JN5a/9+EIxEgh
	 LQ2lA8rATa5iGF5XC0+n9LUXUSGAp1oesz00KrkzmD1Zp2FpVFfcJLBQe9jcj/ByfR
	 giLdIAgPFSm9h6Ne7pqC8J20hzX7q35T3N45lqJ5gCKoURfbAI3loEvEQcQn/HsYXz
	 LwBwP6NrBeLhz0vh0UTUOMW1I/Y9ISEOHtreERVxwf+LZoLX5MW5tDpOpWaNeWeWE2
	 0j6pbN7YhVNDHkO5PrzA993DlcKoM4TyEXtbfJrkvMHwtG0wlUFotN/lb6fbiD9Ro0
	 ZXC0snwSK2mRw==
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
Subject: [PATCH 18/25] tpm-buf: Remove sized buffer support
Date: Sun, 20 Dec 2026 03:10:29 +0200
Message-ID: <20261220011037.1461168-19-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220011037.1461168-1-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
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
 drivers/char/tpm/tpm-buf.c | 25 ++-----------------------
 drivers/char/tpm/tpm.h     |  1 -
 include/linux/tpm_buf.h    |  7 ++-----
 3 files changed, 4 insertions(+), 29 deletions(-)

diff --git a/drivers/char/tpm/tpm-buf.c b/drivers/char/tpm/tpm-buf.c
index 37407aaddc77..5e9c5152349c 100644
--- a/drivers/char/tpm/tpm-buf.c
+++ b/drivers/char/tpm/tpm-buf.c
@@ -37,17 +37,6 @@ void tpm_buf_init(struct tpm_buf *buf, u16 tag, u32 ordinal)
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
-}
-
 /**
  * tpm_buf_reset() - Re-initialize a TPM command
  * @buf:	A &tpm_buf
@@ -93,11 +82,7 @@ void tpm_buf_append(struct tpm_buf *buf, const void *new_data, u16 new_length)
 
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
 
@@ -129,19 +114,13 @@ EXPORT_SYMBOL_GPL(tpm_buf_append_u32);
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
index 459c0bc4b34d..04bfde893173 100644
--- a/include/linux/tpm_buf.h
+++ b/include/linux/tpm_buf.h
@@ -27,15 +27,12 @@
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

