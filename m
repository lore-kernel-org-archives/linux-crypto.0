Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203681;
	b=rLUfI7E9sOiNAKQ2nfli36+aCxuG1zSJZ+8T542BywH6sfWuYoOZcKqTh9HNCcHzVBX5
	 e6U8kKBxyoX8xPri4nR36oPseuB/2oQzeo32n5dRVG3qheAnYXXzUmmoAEwvpHCYeSfW9
	 KVISfKvTGZRQ8EtYLkdSnIDMwBD+BizvMQrJkgN7WTcIyHJqu3JJTgu1MZyrJfCaRTCwJ
	 77E+rdsQbFMED9qLlQG8LjnIRloNGb14U2DJpWPYJb2fGIIcUW+Pt96Chp+1o3OXycFmk
	 kEvpVzCqGu2b/eSUZdpbi0plYieK72SIw+6wTHmvoFHVokdNwq3B9bbiM8zLPhQWjfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203681;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gm2c2Zwo+rj5e8Dz+IFUA8fIwvBNUQHiTktrXxlfMdo=;
	b=TtRldClTrzRKQ9qyXYP+wigO7mlFs4cdPc+ctTz3RXyrqU5YgKTPTEl9jb5VsiDLx2Pk
	 W8RCy3iKI7TkmeV/k7o44s6iv4mUuXvmp8+yV53JOBpafIE0FsUpHp2/lx2Tg4pNgSuac
	 KjHOEKyLuwi5FHnta2KwMFRzCxOs1Pi/R4rKxlAlTC/P/Bzwf4yn1uPnN1P6xGaLcimlA
	 MrXE/qf+i86Z5bEQR1zprXyYBWwDaMTLSc6mtIt5AHq3ibANwExNerAxi9VWNXXBEG0Nz
	 w/OwWRvpaQ95kT800wpDRnHB+1ED+Rqk7Rcwjn2YVFmuxhnC0xnsmjlpt3hq2O8rk+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b="T8y7Q/2N";
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C96606A32C;
	Sun, 13 Dec 2026 23:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C96606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=T8y7Q/2N
Received: from email.seznam.cz
	by smtpc-mxd-6df5d499bc-nvfvc
	(smtpc-mxd-6df5d499bc-nvfvc [2a02:598:128:8a00::1000:a0f])
	id 2a6cfaf1d498485b2ae274e9;
	Mon, 14 Dec 2026 00:14:25 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797203665; bh=gm2c2Zwo+rj5e8Dz+IFUA8fIwvBNUQHiTktrXxlfMdo=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=T8y7Q/2NrMvN7LKsEQRfPLBBa2YUfLZBQEsvTAq67EdmpNdHuyhzDpAeLdTTkrr2S
	 nM9KKecYabOCeFpDUu/BdHWRUXXInM5CIu4icGJyVuhomVh8qFBrkbfsNlV1tY1aWc
	 CtYcGzIPwXhm3ss8i0X4s9gnSfqU6AL8rn6mCJTGPoMO4vP67SWacwkp1H6wuALK/l
	 RNQeQj0qCGXqgvW4i3b5CzB8fNsh0KricgFWgc8RgCUtmZVireAcLebEQw/Zmi/y3Q
	 9ymjDGsUCIN3ntsOLM7OnZ0zazPSobaoPEjh6nEXhONWkhMl2FaJ0mb3AB4V4ag8GG
	 8olTbajn1HeDQ==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-h68zn (szn-email-smtpd/2.1.8) with ESMTPA
	id be174ab8-ba25-41c3-b79b-248a2016f5f3;
	Mon, 14 Dec 2026 00:14:03 +0100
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
Subject: [PATCH 2/6] crypto: mxs-dcp - Register only the hashes with a software fallback
Date: Mon, 14 Dec 2026 00:11:28 +0100
Message-ID: <20261213231310.397182-3-tomaspaukrt@email.cz>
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

The core allocates a synchronous fallback with the same algorithm name
for every hash that is asynchronous or does not support requests with
virtual addresses. Without CRYPTO_SHA1, the allocation of a sha1-dcp
transform therefore fails with -ENOENT, and the same applies to
sha256-dcp without CRYPTO_SHA256.

Register a hash only if its software implementation is available. The
driver does not select it, so that a kernel can be built without SHA-1.

Fixes: 04bfa4c7d511 ("crypto: hash - Add HASH_REQUEST_ON_STACK")
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/mxs-dcp.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index eb6170b90deb..0034be2be359 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -1178,6 +1178,12 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	/* Register the various crypto algorithms. */
 	sdcp->caps = readl(sdcp->base + MXS_DCP_CAPABILITY1);
 
+	/* The core needs a software fallback for each hash. */
+	if (!IS_REACHABLE(CONFIG_CRYPTO_SHA1))
+		sdcp->caps &= ~MXS_DCP_CAPABILITY1_SHA1;
+	if (!IS_REACHABLE(CONFIG_CRYPTO_SHA256))
+		sdcp->caps &= ~MXS_DCP_CAPABILITY1_SHA256;
+
 	if (sdcp->caps & MXS_DCP_CAPABILITY1_AES128) {
 		ret = crypto_register_skciphers(dcp_aes_algs,
 						ARRAY_SIZE(dcp_aes_algs));
-- 
2.43.0

