Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203134;
	b=KQf1KFMnYS7ZmuGP9Jtr89s4u7JQdSVnmswtRoqgqTns26/yuLppuL6fsfe+lAqtxfdO
	 XOBs39asxDwlPimSgJPkyNUdCbvxmHR1xwQpoxnK3KbzMFTSaq5MomG6HzGDynGUm63o2
	 dj4KssQlaT9Rw0cTdFGwy/o6PIlrciwArHKOi/X85sCdBozp4pf680hnxMfqtggQN3XgJ
	 VlMPBE6s7jOKnrWl33yDeuscIXOZfE3VHzxeM79OKXveCXBTTdVORYuHJjlE8yRa/uJLB
	 76v3AK1riMVhn34cNVHAWXUOEKMpSaW7wBLfSbEajcmN4IYot6nQpcmoZtnDrAbay4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203134;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nhH05AVKRa2sqqZQkmGo2RVXRl2gz3uUU/YrVCeQYjY=;
	b=KYiWfg2PJulEvrkug2r8IGAcyIu+j2J5Cp/WsnGs1GaSvuucBkYNNaaH+frl7eRyOw+D
	 cyJHxAOiLzC7c++eCbCnLvRxRSM4P7/tmHoFLfOTzxFlviTimKWdk5xuSYV5KlBDtfp9m
	 4s+A7iAptM/F+6bVV7LrHypdQYk6poAjC+CRRXJtoQK0CC75Sl8Ed88cvOalAZWbxQwOQ
	 JBEn+OmNzMPeQEdk3tCGoABZ5NuauEj5FBUmApcD74XG6oMPWp8USOz3a1Um3ZH9AeXMw
	 vlNgNJKwilNPXfZcNY9E59ys7tNgr028WCIh0QBBihi/DA0MwfiJvqpOubh9L6DxqOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=HEEzD+n5;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3EE606A320;
	Fri, 25 Dec 2026 12:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA3EE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=HEEzD+n5
Received: from email.seznam.cz
	by smtpc-mxd-6d8fb8bb44-lmf29
	(smtpc-mxd-6d8fb8bb44-lmf29 [2a02:598:96:8a00::1200:713])
	id 0c7b0d88f28fbf220cf58390;
	Fri, 25 Dec 2026 13:51:55 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798203115; bh=nhH05AVKRa2sqqZQkmGo2RVXRl2gz3uUU/YrVCeQYjY=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=HEEzD+n5Lu5s7cfM7m3XYPsYjQsgNL3+NBvS+pQmV3vmeAlWeVvYSBje/mXnnyfEg
	 UR/P7Gm4QdOfPd9gfAyeRApNQqNoR0pJP7Xyer2kFh0meekiLKhMrtGoIKHXtC2bEQ
	 W3YL0EDqSYmPg2RB8su3FQDVIaGvstEu8SWx962rOnQFxty6/yr8ljiQaK7/ZbycII
	 kg91hEjOANzbw0KOQtaXoAMRVBxFa8UbL1/I+WxyKnqyNtcyBLFPwGcXW7FUUqDoFz
	 REWcxwcBLOdovyBR4+703KJEa5QIIlDNAVvHl5ebzw+frJQ5RfIhO+xsC/I6oAtFId
	 ZAk76B83LpWNw==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-bx6cb (szn-email-smtpd/2.1.9) with ESMTPSA
	id cdeceaec-0280-47e2-b451-62b78c4af23a;
	Fri, 25 Dec 2026 13:51:54 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Tomas Paukrt <tomaspaukrt@email.cz>,
	Eric Biggers <ebiggers@kernel.org>,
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/6] crypto: mxs-dcp - Do not allow unbinding the device
Date: Fri, 25 Dec 2026 13:48:34 +0100
Message-ID: <20261225124926.3025114-4-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225124926.3025114-1-tomaspaukrt@email.cz>
References: <20261225124926.3025114-1-tomaspaukrt@email.cz>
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

The algorithms are registered globally and a transform holds a reference
on the module, not on the device. When the device is unbound through
sysfs, the transforms allocated earlier stay in place, but remove()
clears the global pointer to the device and devm frees its memory, so
the next request of such a transform dereferences a NULL pointer or
freed memory.

Suppress the bind attributes, so that remove() only runs when the module
is unloaded, which the module references of the transforms prevent as
long as any of them exists.

Fixes: 15b59e7c3733 ("crypto: mxs - Add Freescale MXS DCP driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/mxs-dcp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index d1d32a83056a..18587da454e1 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -811,6 +811,7 @@ static struct platform_driver mxs_dcp_driver = {
 	.driver	= {
 		.name		= "mxs-dcp",
 		.of_match_table	= mxs_dcp_dt_ids,
+		.suppress_bind_attrs = true,
 	},
 };
 
-- 
2.43.0

