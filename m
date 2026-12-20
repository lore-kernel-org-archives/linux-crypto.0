Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793285;
	b=FrvDiVE/TfO8XgWnM53cW2pHNkZH+Gmieias7Y7hSgC/ZWJKBwU6XkRU7s7bUQjxVF6Y
	 1HbRCuSItHJSZj8Ug/n9a0onuxyJgdpcG9CgPuppO6aMdMm0RInvNPtyw2YvNwInhfIPI
	 fdWclKGM8ZG1dGhekEBMy+QjxpG9z8wmVwKlZz5d+CnJWiSb/nnO//kuvlEn8M4jqAiBL
	 2+XDlC/Z9AnBiT0Xy3OmBwbd4vKQWhg6eELVL14crK5BRZ0fhqaYvISbS3ldFcrgHEu4E
	 QYGubbchKGSGidHXE1S5uT8XIPDfZ4i/9Zov9asLJlA1mUHgG2/8h5p6aD9Uq8xC0dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3n+9gwdKmbau8wSe+roseh3NMQHx2k7HpddJ+zOJSOk=;
	b=04HrmdfNv11kDpv9I65bITSlduWymZ+6mxt5ErMug+bU7vn7u+6DAG1TmE6Ei/kcMjz6
	 HRcrSS06N0QEX9lqiypOhGcr5gl+yR8ifYytVXVkwlBDMStfeuf+BW0EzNHPbkmV6lNem
	 OgCx2AS8lLUwD+9bmNSyz8O989h4gtuaQnSHqzbCdyhfv1fqtJ4sXRJAOmjBUZayHN2wg
	 Xy1Bx4KDQoNUGYeQvYhJa8WG4+TdtgW1jWkqOYffbqBWjlesJKYxaWdcblDuL5wu2s1p3
	 6/XRHbL0i9Srccm9KWc+9ocuHJBKPb0MIJ0q88WVvz2MCeIgj3B1eIv0EJuo42BQWVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=GwCVbIff;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D380B606A338;
	Sun, 20 Dec 2026 19:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D380B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=GwCVbIff
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-5nwbq
	(smtpc-mxd-64cc55b57b-5nwbq [2a02:598:64:8a00::1000:a10])
	id 39aacba3c75e7909392445bb;
	Sun, 20 Dec 2026 20:01:10 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797793270; bh=3n+9gwdKmbau8wSe+roseh3NMQHx2k7HpddJ+zOJSOk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=GwCVbIffThFBPIeEBo1cvYFKZBBTjii+MDlOqT5l7LaunIUA7OARK0wg6VSIyRK4k
	 U+7WYOXwnv9QUNXgr72jWD+LOLRihJSg4OaL1K8w4Irwvfi+c5E+XfUHR+N6MqqY2l
	 AU6y+1Khme7BMAA6B4H2EOp2xNmcggbPi+0ETuokm23Bc/8hFDYOKwvpu0LqHdgfbV
	 yelwEv2R5Fk01sf/6zlK0lcnvFyZd1PLC8ua1FdlMDOjMTK0HgzLpL1nxUiSe+bO7n
	 yLsqUK611bM7ImWncaajqIeqDPaIC0xPgmQJxSq6/nzRStKWb0+VhTRnb+x/Zg8nno
	 URICdOVxkfmJQ==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id 2fb3f809-54df-4313-a88d-5d441ef26063;
	Sun, 20 Dec 2026 20:00:35 +0100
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
Subject: [PATCH v2 2/7] crypto: mxs-dcp - Register only the hashes with a software fallback
Date: Sun, 20 Dec 2026 20:00:00 +0100
Message-ID: <20261220190011.313877-3-tomaspaukrt@email.cz>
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

The core allocates a synchronous fallback with the same algorithm name
for every hash that is asynchronous or does not support requests with
virtual addresses. Without CRYPTO_SHA1, the allocation of a sha1-dcp
transform therefore fails with -ENOENT, and the same applies to
sha256-dcp without CRYPTO_SHA256.

Register a hash only if its software implementation is enabled, either
built in or as a module, which the core loads when it allocates the
fallback. The driver does not select it, so that a kernel can be built
without SHA-1.

Fixes: 04bfa4c7d511 ("crypto: hash - Add HASH_REQUEST_ON_STACK")
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/mxs-dcp.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index b418811675b2..c329f275852c 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -1177,6 +1177,12 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	/* Register the various crypto algorithms. */
 	sdcp->caps = readl(sdcp->base + MXS_DCP_CAPABILITY1);
 
+	/* The core needs a software fallback for each hash. */
+	if (!IS_ENABLED(CONFIG_CRYPTO_SHA1))
+		sdcp->caps &= ~MXS_DCP_CAPABILITY1_SHA1;
+	if (!IS_ENABLED(CONFIG_CRYPTO_SHA256))
+		sdcp->caps &= ~MXS_DCP_CAPABILITY1_SHA256;
+
 	if (sdcp->caps & MXS_DCP_CAPABILITY1_AES128) {
 		ret = crypto_register_skciphers(dcp_aes_algs,
 						ARRAY_SIZE(dcp_aes_algs));
-- 
2.43.0

