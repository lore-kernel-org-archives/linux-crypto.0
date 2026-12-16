Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454938;
	b=zVS0VBn/B5LvSnSjU4VMgYTm2MYYN/W8t32EMqfbE+cXv5Ck1GYab8LLew7Ooh45Z0Ng
	 CnGmfnk/Qqc9SbNI+kwBF+LbvO6Y+DxNUBEQvCV8VmCZa1DFLxy6eKAh4qIpKcKBOU0RF
	 vomzECRH/tCv2s454coM9zhJQGu29J1VeyHl8VCZF+AOWMI3t0BAbB5MI9Uy46lc/JL81
	 Iadi8HeI2Hn+QywlU8hqfMwypXOU91UyfbC53sjpAPFayBMGs3e32NfkV/3vzQAnb8oAv
	 At6IAnRMIpZfap1oyYhhAyhf1iNb3+SWaGUSpxvFEniFsHto255OFIqg3iDDmMSHhMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454938;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jFwISrLI6cu9ClVDTh5Uy02vIlmFfCPrYvvsS5zIk7U=;
	b=rg8sNr46JRAn20HWbk3RsKAuMJsT5CSqDBgUUhGXFW9Nh/71sMtRBsfFLMOmLpdnWkLE
	 aUCdVTebpFDJ5gZuzwtttnjRFyZqEgknl3eMMYtL97q+AH1PYI+iRgVg25DWEG0PDj1p+
	 PIToCw9pEwdZzpXxjmqGgd0qkx/3ZSkFq3Xhs7+ejqjdA+RYjHtg0WA5vRIp/ttLQKjWK
	 SODKcwK+Rac1KllmUaXxbgUld6Br9piUZEeKhH4rcp2Rry1MfqeuKXBPpZh4kRkoh3C93
	 3ZgpsZ8bU8kt5ZGKhE6y3Qud4BUVRCDx28xNd4G5RZsXPixBEXi10CO8s9sewNH91MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7gnw58D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9045960A2634;
	Wed, 16 Dec 2026 21:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7gnw58D
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B56A81F01569;
	Wed, 16 Dec 2026 21:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454938;
	bh=jFwISrLI6cu9ClVDTh5Uy02vIlmFfCPrYvvsS5zIk7U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W7gnw58DUk5nJqq7gqwgUkmB5GQNScxXwzHeKpH5rk0Qigib7gtDyRoJ73lt2nj2I
	 hFAYilIas3S7jS/ZigoTTzlmsLwC6XyLlap/jK2w+XLZoZtxefyy4vA1+cRdpaENp7
	 0Sjbqzh616F/bR4DBGiKsJm722+nL/W+AHZwtGXUpZR4Lu+NRJSA1+CVL8xC1gMtkD
	 FKfHWNwvAvnPi3JFHdWkMYLWcZ+iWhaIr7mKDlDtPkyJXM2Uulhg+fq4Q+3iPFQScm
	 5r7qNEEuLXZo2RETJow7UmHacAQtwdPjLQAapUwdGD4SIw+9v0UkVi/WmrRt4pisuK
	 EJyWPRgZVAiJA==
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
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH v3 15/37] tpm2-sessions: Reject mismatched response session attributes
Date: Wed, 16 Dec 2026 23:00:49 +0200
Message-ID: <20261216210111.2704474-16-jarkko@kernel.org>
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

The response HMAC uses the command's session attributes without checking
the byte returned by the TPM. Reject mismatched attributes before computing
the HMAC.

Link: https://lore.kernel.org/r/32a8d3f585f08d3f19a591c456fc6cf597627dd8.camel@HansenPartnership.com
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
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

