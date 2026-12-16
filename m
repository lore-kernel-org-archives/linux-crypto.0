Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454893;
	b=C1xtEHaXcml9RADp4urW5lOiCBu6EtJb9HI2DwfCxoHwo1UV3Nlq2vrwtLls+JTBPTOx
	 wIT7WUoMc0DSWhRdE6ZjLS2yWQuF1Fp4gohrBzxpiVE5AjpRC7XYcfCLd3AX4fR6UHmQ3
	 agT5btvL5zENc4Pzq1POmRQjrXjbDvAJMDzy11NTQJBOJ3kC56y0kEhLP991KiL1iq1X2
	 wR5vWEQdRdqlqKCsjguZi/6YVxDPeDNVY8jwgpmbshAix5h8qmeRuM2qDs7/HMOK+0C5R
	 Id0inYXDsz4ebQtUyAbNp0vvskRfeWcq/wTxbSKUGFzU//GqhX8yYHijiZApRykansw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454893;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1sBwo+xiBY15o+uzUy/K7Klb5ZT84ui4+nVo0IfHFFM=;
	b=bp2DmzxXp+1SYu9Si472DxcpJm2QZOYJHpXZYQGByUQ2gK7ftr+TW/YjDr0C9urH7UD+
	 uLYy8noiy3Ex/ipvRDmG5fzpXLJJCpKs8byD45bz0i/zNrWkrezNIlMXsIjm3BY8dMzUh
	 YK52tAYVjxDYacmZ5M862ZQQY/x9MD6NpysFUNJFoPgnYhYgfRai+TFOOkAsysRfqOTJH
	 N+V+4ifsj8IaaeebgdctKg5hgdN+qzW5Z3+LqaJzmiEepADwvgMbhN4rdG6e2xEKtKqXz
	 eMAYlarQCspt3lNZW7EDPen7hc9biFlieUN7egrm+nXcXbQbk9pnvKLdssoNDBl3ETg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsZTAE+A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E20E760A3824;
	Wed, 16 Dec 2026 21:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsZTAE+A
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0BF871F01806;
	Wed, 16 Dec 2026 21:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454892;
	bh=1sBwo+xiBY15o+uzUy/K7Klb5ZT84ui4+nVo0IfHFFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CsZTAE+Ac+laXvcNdRakjUT0T45kR2yNvQJsbkB5nX+qcr8hGfFF7Byw6/fKkyqRm
	 /SMgwWsAK6FylEyQh79D2CK98ZMOIUFerLYeboJuDkgm3w7vpSTE8bCwUS6QdE72Tj
	 Bf22D6u4Vuc9f24q+P62+vMQ3VzWkd8OdtPyhbS8QZYg5CXK0+RlHzhclFNofBJ/1R
	 WuT1yxYHv9yVCFHgW8INIjfXRLzk0H/1+zN4vQYwAFhMvOFJPhRbwpnweivwUylMp1
	 WBKhXLzn4sHKPw411aPcNTlqeSwN+1eZEjLUto8GAPfXhI7FELuwO7AJy0RItq5aU1
	 tWdrwrKM2Ft4A==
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
Subject: [PATCH v3 03/37] KEYS: trusted: Always use TPM2_ST_SESSIONS for TPM2_Unseal
Date: Wed, 16 Dec 2026 23:00:37 +0200
Message-ID: <20261216210111.2704474-4-jarkko@kernel.org>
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

TPM2_Unseal always needs an authorization session. Set TPM2_ST_SESSIONS
unconditionally and drop the unreachable TPM2_ST_NO_SESSIONS branch.

Reviewed-by: Jonathan McDowell <noodles@meta.com>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/keys/trusted-keys/trusted_tpm2.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/security/keys/trusted-keys/trusted_tpm2.c b/security/keys/trusted-keys/trusted_tpm2.c
index 621f8ffba17e..df56901cb13d 100644
--- a/security/keys/trusted-keys/trusted_tpm2.c
+++ b/security/keys/trusted-keys/trusted_tpm2.c
@@ -500,10 +500,8 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 			   u32 blob_handle)
 {
 	struct trusted_key_tpm *private = options->private;
-	struct tpm_header *head;
 	struct tpm_buf *buf __free(kfree) = NULL;
 	u16 data_len;
-	int offset;
 	u8 *data;
 	int rc;
 
@@ -543,15 +541,9 @@ static int tpm2_unseal_cmd(struct tpm_chip *chip,
 		tpm2_buf_append_auth(buf, private->policyhandle,
 				     NULL /* nonce */, 0, 0,
 				     private->blobauth, private->blobauth_len);
-		if (tpm2_chip_auth(chip)) {
+		if (tpm2_chip_auth(chip))
 			tpm_buf_append_hmac_session(chip, buf, TPM2_SA_ENCRYPT,
 						    NULL, 0);
-		} else  {
-			offset = buf->handles * 4 + TPM_HEADER_SIZE;
-			head = (struct tpm_header *)buf->data;
-			if (tpm_buf_length(buf) == offset)
-				head->tag = cpu_to_be16(TPM2_ST_NO_SESSIONS);
-		}
 	}
 
 	rc = tpm_buf_fill_hmac_session(chip, buf);
-- 
2.47.3

