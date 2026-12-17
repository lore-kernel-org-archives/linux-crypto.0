Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466148;
	b=43uSAmQntBGaWr0oQv09puFVXYWnMHGEXa9c/P1Gqe90YX7n9ta+Q876ukhK5OSlkrFC
	 XI3j5LW64eM3A9lzq3M+YOHkNHe08iOqhAsKx82pWy5JLcdyOvi2vw5Y0n8cPJ4wC4nWp
	 x+/zEw+gkomTGUotdjVfcrz57OG5uY5FXpnMK/XEJ7apE5fs2POpcsFDTpA4wh0r0eWlC
	 NsQvIN25kjMrIlLrjv1QY9Wbcb/4XifnO6mhKFSwXYWwCrxWZALkL5LrzqM+dAknIbItY
	 Q2tTsFBDY6f9nB7jYYJc1OughKKZCGrOISAZv4TMLO8quUUZt1A6EsJVjqFtgoNW2kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466148;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Mr8hZF5DIfGCeyEkF5vPFIbyBqBHIVNzKy2kO3O165E=;
	b=J6C7yj5ALUHdZRTqwBteVASpdzkBAKZFhUQfFkcU/AthQr1kJi5CAG1a5yAe7DRE2CC/
	 EIZk3U8QpQ/uvZoVJksQyNoZ3LPQY8QbU8atwx7Qc+l2coE/9JvHE1C79tF03fIivWrVP
	 aI1wEsZ4T7GRj4LSSenxNB/uHleLV2wm1EctHEEJt6H9YK7laaluIPYgiemcSNZK4RTed
	 uYON0498m1QN3NM7tyMjmsRFr9ZkXHouyR6FXW9/Ser7w4BT+hOeBW6BpScn6U7IwoS6c
	 /u3edfen6aHN/gokHOiG6tSlM2jdaK5IHi0rH2AZ5C9xlGlUUsQSYBA0T9pCcQj//jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RwJKjZD4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 18FF7606A321;
	Thu, 17 Dec 2026 00:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RwJKjZD4
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 14ED01F01566;
	Thu, 17 Dec 2026 00:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466147;
	bh=Mr8hZF5DIfGCeyEkF5vPFIbyBqBHIVNzKy2kO3O165E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RwJKjZD4byS0mWSVW3ECK+ME4VbGskenkF1R8tM5XYZcwHz893K3r62eXp4aupUkH
	 +6Nu+LtlCc3h8jWxbJ+gbXikV9SWA/ADHDBR9zwemI5tDIKU5/M3MNBVUJYejQb8J4
	 RyKFQDvzZ1XvjMV4UnAlCjr/jWxCvxAotg6kcN3qP+Snh9fHfw40ObLvUwuelS7zsC
	 sZTyejUqTOAUPW8YC0nktJ5jWQ7IcFC4kO9bDDXhY9wZPsNtm1hm2v/BGclBiJJCUi
	 1KDBswRedBqTJ9jHwB+N3vW1SqevtyIBQmRfl5fXCoFFoI1t0Obae2JI4X6QiY+c5b
	 3f3IedN3FeLVQ==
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
Subject: [PATCH v4 15/37] tpm2-sessions: Reject mismatched response session attributes
Date: Thu, 17 Dec 2026 02:07:40 +0200
Message-ID: <20261217000802.3450604-16-jarkko@kernel.org>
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

The response HMAC uses the command's session attributes without checking
the byte returned by the TPM. Reject mismatched attributes before computing
the HMAC.

Fixes: 1085b8276bb4 ("tpm: Add the rest of the session HMAC API")
Link: https://lore.kernel.org/r/32a8d3f585f08d3f19a591c456fc6cf597627dd8.camel@HansenPartnership.com
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 drivers/char/tpm/tpm2-sessions.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/char/tpm/tpm2-sessions.c b/drivers/char/tpm/tpm2-sessions.c
index 67554d027da0..0debed43a97b 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -679,7 +679,8 @@ static int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *bu
 		goto out;
 	memcpy(auth->tpm_nonce, &buf->data[offset_s], len);
 	offset_s += len;
-	if (!tpm_buf_read_u8(buf, &offset_s, &session_attrs))
+	if (!tpm_buf_read_u8(buf, &offset_s, &session_attrs) ||
+	    session_attrs != auth->attrs)
 		goto out;
 
 	if (!tpm_buf_read_u16(buf, &offset_s, &len))
-- 
2.47.3

