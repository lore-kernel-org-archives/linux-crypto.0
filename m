Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009346;
	b=ZWKd3HCvTD4e5cLyaYHUl3J8J1kdhtaCZR1T6EznrYIHFcU2xO6J0Iy6wK6VDktYGg+4
	 t6+8ApQIDnlTHFEoShHUan+f1goiguaxY5ZC9eM57AMf8J1ly8lln6ij7YirHTsyW2WC7
	 bfF1DwXOFimt5GfKFL2yYEwD3RsbhSNTDZZjFM9pcZIsB0nsvZZ+1I+XUr17xhXbRUr3U
	 GelhOsLQdnkeddpNx4W0VTBuk+qiLE6WvBqrQ6sSnBwrAJmuAJgVANbeR1B6zRVd5VCDQ
	 uQMpJRGLF4Rp9JYprrx/gJU+keXN49+XweUfMV14RMEbSPUI0kuc3yZZvv5waBXY/mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Q38R+ixqeEOkWgePuTvJHuS2hCL5g57IClbdmUqAc9w=;
	b=L7qnbWjCuz9PBKBZ6UEgDykOcHChbr2cZ0Vw2hXazSZXwv6q6Kj5nWlFgzTUWEl3Ien3
	 xMEA0Gm/kBshHkH5tTB8SunrEBUmcwS9lH6nIzGj24h1slSAs+lo61YiBcuYBKJgyWCuL
	 oFAlag1hTtv6BfDlYqMFgx1+TVTs297yE/KkggQ730ciGUmCnLk8qG8ofxiFqVh+zG7lw
	 vABrPt3AKTivDBXO1/w0nkUSm2DOUut4V/7DB7pk1IP8vTsfkloie8+6zvav63VgH4RAV
	 hmraENPKDe7F7bCUtVW+G+n1ValiN11CtGFCyEJ5hoWT9GBMyWx2r9WGUupNmJ7yPXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWhSHlZy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A68606A68B;
	Fri, 11 Dec 2026 17:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWhSHlZy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0476F1F01565;
	Fri, 11 Dec 2026 17:15:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009346;
	bh=Q38R+ixqeEOkWgePuTvJHuS2hCL5g57IClbdmUqAc9w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NWhSHlZyH0FQ4hw7MnsxZISFYe+vV+9KKreZU3/HbGERH9JHHBCfmdoI57JCiVkFm
	 nIqA/z/iYIlmkseoMp+NmM1DWHOr8i9HP2EsVePZlLMIlvjwbCseaZgBc0XiVMWb9u
	 bpxWBHdPsvw7QEq9rAUknpaQGlmHs3TS6crjVgTG+HBWEeSSPcfr1MIrnTYsIcsre5
	 S96S5BmMCGCF5NgrSmEKq4QdOsAQaiq7oU+6uyX1+sDvUow7vXwEnXfUw4Pil8D2Uj
	 OLAbAjPsbM1djZq73cKgPtyQmG74w1h6vSnktluLH/q9k4xMkvXDhRui4EYXy3s4pC
	 pco08P0gv+T7A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Neal Liu <neal_liu@aspeedtech.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Thomas Huth <thuth@redhat.com>,
	Dhananjay Phadke <dphadke@linux.microsoft.com>,
	Johnny Huang <johnny_huang@aspeedtech.com>,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 02/12] crypto: aspeed - Use software fallback when cryptlen exceeds DMA buffer size
Date: Fri, 11 Dec 2026 17:14:09 +0000
Message-ID: <20261211171522.144882-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211171522.144882-1-lee@kernel.org>
References: <20261211171522.144882-1-lee@kernel.org>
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

On AST2500, aspeed_sk_start() copies areq->cryptlen bytes into the
fixed-size coherent DMA buffer crypto_engine->cipher_addr (sized to
ASPEED_CRYPTO_SRC_DMA_BUF_LEN) via sg_copy_to_buffer().  Because
aspeed_crypto_need_fallback() does not check against
ASPEED_CRYPTO_SRC_DMA_BUF_LEN, larger skcipher requests overflow the
DMA buffer.

Return true from aspeed_crypto_need_fallback() when areq->cryptlen
exceeds ASPEED_CRYPTO_SRC_DMA_BUF_LEN.

Fixes: 62f58b1637b7 ("crypto: aspeed - add HACE crypto driver")
Closes: https://sashiko.dev/#/bug/linux-247abe65-4d73-4579-a319-681f18a90b2f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/crypto/aspeed/aspeed-hace-crypto.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/aspeed/aspeed-hace-crypto.c b/drivers/crypto/aspeed/aspeed-hace-crypto.c
index e7d3f611df05..ac20452f4259 100644
--- a/drivers/crypto/aspeed/aspeed-hace-crypto.c
+++ b/drivers/crypto/aspeed/aspeed-hace-crypto.c
@@ -49,7 +49,8 @@ static bool aspeed_crypto_need_fallback(struct skcipher_request *areq)
 {
 	struct aspeed_cipher_reqctx *rctx = skcipher_request_ctx(areq);
 
-	if (areq->cryptlen == 0)
+	if (areq->cryptlen == 0 ||
+	    areq->cryptlen > ASPEED_CRYPTO_SRC_DMA_BUF_LEN)
 		return true;
 
 	if ((rctx->enc_cmd & HACE_CMD_DES_SELECT) &&
-- 
2.56.1.987.g2ec0ab4260-goog

