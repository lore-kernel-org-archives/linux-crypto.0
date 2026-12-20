Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793278;
	b=lmMbvHv5PPVf9a/td31nOb/ym9ci3toGQ/JXDc5th8k9FsNL6+DmX+A7j/OTswcs9TAp
	 EUFe/lHIjImNxtKnCjOKds86wAr/Mh7EdsnBkghWuxYLvvl//lcklJzTti4kaaANv37de
	 rsSZkA5HMBombYg5BQvKj+g0YqZcwvf5vGTR9451viDcFBTW/BWysQHUWSm2kCODvwvAj
	 fDch4wymDtclgVswdqcIi+Aee0a2025/unFGFyg+wnBMcve08XlV2rEdzchMqZQeuD3Q8
	 Qh1ePa2OXN8UuLLz0x1AFZvFgjv6h7m2ol6cVavntKyGaK/xEDc5uq41w/7KRCqAnSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lbeHAxg79sa0wlgC8gKkjTRJ7XWG3ZpHuO85qDqYcGY=;
	b=YO7RZbv4rC/7aEI5/q3dHpX6qTsdGhwGfDvw8is+jLtjWcj3QNZa+ZEN6FCvuGuwoE98
	 EVy8XB82ioxAx3gemfc4+hne6ipRQRclhc9qBnT71xoMPZPhYsaQ7R7ub0vu7XcHp2PJN
	 IHiWG0XAwQkDN6SIXCX6L0P2gtxuqNGpOOrf2egnuVGMfBR2yJseYqWii/aR0xMdi7D37
	 HYUyyyg9Ax1MpAy5A0CUNtJxc/1/ijPpYrcy4MTIK+YpsmreDrn6MLVHaMCtNVU/4MVVW
	 jll9ZjqhAGX36OdA13wJPeWnAoSntCN4boK8+huRVwSed+89hyUOXXupJxbDFJPcsXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=bnY5mV58;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23658606A337;
	Sun, 20 Dec 2026 19:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23658606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=bnY5mV58
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-lzmf6
	(smtpc-mxd-64cc55b57b-lzmf6 [2a02:598:96:8a00::1200:711])
	id 7f7d92fe818920547ff31ce6;
	Sun, 20 Dec 2026 20:00:34 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797793234; bh=lbeHAxg79sa0wlgC8gKkjTRJ7XWG3ZpHuO85qDqYcGY=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=bnY5mV58CicN9pCun+/6sQ3nioC4RdRJR7tOyAzHl9O3vZxiL1rGa9s1PkrbJaunW
	 VJZ7ozUhnDEk5ZSmRXx4FJ16PnwJPIKsLPJpK+YVb4CyUJwxTPTiSaeGpAJG/CHiOF
	 XIoBawMhQA2Bul6h0udi/Ih4nAsTqGwexIUdRZquvk0NiQk2lxLMkZuE2Ca+GpW0uH
	 XkCkcPy1gfMgTChw0CsdcKR6F2wL4JPrKwf6OWmuivJLj+QuwNjZukPay5Jiue8BtT
	 GaTUbXkuMt1gAk6Ha2N9ORTlc6z9KAW03fyidCcJy7N4SFBEm0doRJmv3iuvS6T830
	 m24iN4BTtlOKQ==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id 737bf6ce-d0ce-4c34-9384-4363a60f6687;
	Sun, 20 Dec 2026 20:00:32 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Tomas Paukrt <tomaspaukrt@email.cz>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>,
	Marek Vasut <marex@denx.de>,
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/7] crypto: mxs-dcp - Do not submit an empty bounce buffer
Date: Sun, 20 Dec 2026 19:59:59 +0100
Message-ID: <20261220190011.313877-2-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220190011.313877-1-tomaspaukrt@email.cz>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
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

The data of an AES request is copied to the bounce buffer, which is
submitted when it is full, at the last entry of the scatterlist or when
the length of the request has been reached. If the length of a request
is a multiple of the size of the bounce buffer and the data ends at the
end of a scatterlist entry that is not the last one, the full buffer is
submitted first and then the empty buffer once more for the next entry.

The transfer of zero length sets last_out_len to zero. The CBC
completion path then subtracts AES_BLOCK_SIZE from this unsigned value
when updating the IV, so the IV is copied from in front of the bounce
buffer and the request returns a wrong output IV.

Submit the bounce buffer only if it contains data.

Fixes: fadd7a6e616b ("crypto: mxs-dcp - Fix AES issues")
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/crypto/mxs-dcp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index b0e21aaeaac0..b418811675b2 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -375,8 +375,8 @@ static int mxs_dcp_aes_block_crypt(struct crypto_async_request *arq)
 			 * If we filled the buffer or this is the last SG,
 			 * submit the buffer.
 			 */
-			if (actx->fill == out_off || sg_is_last(src) ||
-			    limit_hit) {
+			if (actx->fill && (actx->fill == out_off ||
+					   sg_is_last(src) || limit_hit)) {
 				ret = mxs_dcp_run_aes(actx, req, init);
 				if (ret)
 					return ret;
-- 
2.43.0

