Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551534;
	b=zDOntr930k7132/Tub4nmR13VwB7AGMfmufWcUM7puTvG0PF7+6fxjS0oG2eHqbyzDWo
	 cTyPK/hQjXQ+VVb32xwjUvZE7rq/mwkQmRoatcVXsaNyaEhlUX9FciTn8SRZVheb4nav1
	 VxhbwvHuwNnfM6ZK8PDvSiuinrKiwap8M8+wtlsdUZCIYJl/WWnaDJ43Bs88VhlWqU8Cj
	 Yw3cjXPyXsWy2Lqtbj1q8Sm1eNdvjRdm/QBJCebBj4RM5kzP86euLNEXskQkApg9nmnVG
	 NAjIGVGSMCllo8Dg2GPgQckVvSH3tjqNoVOzqaw/LIJTK4bUlzjTJaITc+U6BYoHArQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551534;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9sRRJpK6RPO+YdK3ZaUqAsw6U5eSi+v+DPlFqlWqa4Y=;
	b=svwOWFuQW4+gjzeUg4b5fRNtDCbriYRKoVk1XxkbV+P1EgjuP2qsBzVxeg35karCYnjo
	 qFIgYxly2lpDiPXnvn41pWnyFHZJ4aLwk8GkL26M7L0Ioz5vAuwxR0zPs+e+dp3wP090B
	 p302JArJnQTePU6zL0QXfxKFsGgGp1Lk9esZ1AKfOgCXAqNfEH6xRYeoQ/sVeMo/qQRSv
	 Zjm07cyIEQSsF+falZUVan1rVWh9YAVo1tVfE4hO2wqFsSMwGWOUO7wNGsB2njmQ1aer8
	 KtJ/iQ6I19trpWE8XvaonIZTZJFM5RZCm0VavI7e5FsEokesQkdTQsSbs77oRKymy6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDdA2FN5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4EBE9606A31D;
	Thu, 17 Dec 2026 23:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDdA2FN5
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 47DCB1F000D9;
	Thu, 17 Dec 2026 23:52:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797551533;
	bh=9sRRJpK6RPO+YdK3ZaUqAsw6U5eSi+v+DPlFqlWqa4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cDdA2FN5HDpWlmFm4OwqgZiKDUjJCPH1kQscrSueh3YPXylEuWi8ebxVsrjDAfieC
	 o6yQtPvxl7dHWySY5LdnD6pEtcClt59F5K6JQ7rxFrUJuV/Cw8d4OPVbhiUAmIgPjZ
	 ZBug2hBPEnbvefN1tOdxQFiDOu8u3xq912fqqh/r87nz4ocDJPaTNirQqmjcNsn8Pr
	 vTn9rirW5AD8LbnMO+BVoJB5N9O5uVtyL0tfyuswuVqOjw2TdrNKAMPZZPUltl0Yc+
	 ol4RLR51KKKORkomGkTRGKSAtMSmK0YlaZc5iMjlxtw+G6d9hbfNF6C3Xw6KM7hDZc
	 uVeuxb8Lst47g==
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
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: [PATCH v5 15/38] tpm2-sessions: Reject mismatched response session attributes
Date: Fri, 18 Dec 2026 01:50:43 +0200
Message-ID: <20261217235106.2732079-16-jarkko@kernel.org>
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
index 6c6a8a4ad77c..dd2d2c89612f 100644
--- a/drivers/char/tpm/tpm2-sessions.c
+++ b/drivers/char/tpm/tpm2-sessions.c
@@ -654,7 +654,8 @@ int tpm_buf_check_hmac_response(struct tpm_chip *chip, struct tpm_buf *buf,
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

