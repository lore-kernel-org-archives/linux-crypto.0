Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203681;
	b=kynCjBIdpjWLxndFN3e/TcZu/zJUpKYxMAE9rGNEfV3UxCPwsANVItK5Qgh1Bd60TDS+
	 LTL+FnylfljBCDefq8jOHRCtVAGcKgOMEhcWjINH+hRJLmYLkonphXoosGhTzUIX8aM2n
	 BB4M6wSmr9KnAx+r5e/8fN4p9mlxjhHFCCr7wFSlXozkIYef0bcrOcuq0EAqzvndPJy77
	 sMrmNLhnmlLl4Yg0DsP3CuGq2nFRtm4cWqFBFJBhf1qB5os9AQPIRaxXRhZsb+FmGhMp8
	 3QpH2fb9wtA7ZhcYmWNay9FDm6O8Se2YT8wiLmX3LeDI/3A7BwIxqE7Z/ImL9Yzs8jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203681;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GFE4DhET9xvMx9jslnQpJcRlvlSyDS7aryuGbos3k5o=;
	b=xqqShhNxhCt2W2vcHfHfOfXPr7One/faed4/AejbMFdWrVH42PvnakU+Wq6jNg2XiMTQ
	 NR8UA9t8HtHtMeFomV2Wo/x/EuOCxXgYAySUqs9Vlvyoxnn+6l9rnq1lUSg31lcyjFG/0
	 cyPRGd3WMnH0OTp/WopF1vZXittvzesj2yu/ogNGPI1Whp0otUdqrFB4Vev9N0Di5tTZj
	 kX7gmhz4lupFeg7SevMfYKEfM3V8P+7A6ZA36b36aoW4bPG+7bzIHCxhcqrD8LbNsndmk
	 2reu/3UsekWqG9ZR1qPvfCqVpYWbSSHqf6CU/GsBujBxKz6XMJ23eyJ9JaNdeDbfLpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=aKv1wFhy;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F96606A31D;
	Sun, 13 Dec 2026 23:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=aKv1wFhy
Received: from email.seznam.cz
	by smtpc-mxd-6df5d499bc-nvfvc
	(smtpc-mxd-6df5d499bc-nvfvc [2a02:598:128:8a00::1000:a0f])
	id 48e1cde8b6157f42486f43f0;
	Mon, 14 Dec 2026 00:14:19 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797203659; bh=GFE4DhET9xvMx9jslnQpJcRlvlSyDS7aryuGbos3k5o=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=aKv1wFhyrwzN91yAMWkT2BpO7A2yZ5dVNy/Vc4OVU1yAfKy3g0SyN6lMf7egKCNJy
	 vnFazYVCfuV8c5lyYmjQ1FrWtb96/Ey25kqCpyE16lwDA90BYmYl123A7v7afidlg/
	 VcO3WHABb5oVmALLWHnzvopjRUSd+vVXqtYczMbcmK2DDYPXbppqqaYf7O++6Euj2C
	 TGnLRcfVX8gyu7WvtTNHeNZ0bvoUev4uLO5W8NGOzOS0+D3hgZi0b1t4aROxYxfFls
	 JW2AEyPuUq1VhPQqWIPXUeql0TL3rw2/NPCamsNQBI9BGxHtJuatLGvuZwoM500XNL
	 s4hn6C6C/WQsw==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-h68zn (szn-email-smtpd/2.1.8) with ESMTPA
	id 0c056852-627d-4a01-9970-53ac59ff5e7f;
	Mon, 14 Dec 2026 00:13:55 +0100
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
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/6] crypto: mxs-dcp - Do not submit an empty bounce buffer
Date: Mon, 14 Dec 2026 00:11:27 +0100
Message-ID: <20261213231310.397182-2-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213231310.397182-1-tomaspaukrt@email.cz>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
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
---
 drivers/crypto/mxs-dcp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index 2273921bb176..eb6170b90deb 100644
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

