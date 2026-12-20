Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793282;
	b=mq6ruMW/NylHzj29hrW6bM1Wfc0o4nGXfEWl4/COHx2LKKFd5ZVv94WamGuJPhm9QfqV
	 TphZK+05YZgC+SHV9kb0UFkaLxaOb1Q2ypc+4kOkI9QW27h7hYH8EmVuFYlOxYESqU2N9
	 x+0EQjl6lvsQ8M2eKfUqAV7C7c3LTO2dNfq6BmpzJGVtYkUUGwTnWc6PGe0zD/0kdB3gW
	 zFqY+jVNsUSvognZ1nX0OzhsSS9DYc7SPjD4bJIjXR3St2+AoILlNVm6MmmTaKG+4JXX/
	 gFvQwMjfQbyQFI5r6poOYdhl/pWLbXWmW0LKTDW3JhDCEfF7hpe9GkfbiwiaIF+VQZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793282;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=erIO4Xoe5qygnH0u7++j2cgixQ6ME2fIvawjn/84ZUk=;
	b=x2U0lrNv05lIKUwryyJXW9L7uS5W2hnemRPcENXqzSqhyhig34gfK1uCIWtgo3lWxHPX
	 y94SxCxzepmZ4M3bwj3YHaNi0H6MGMNCRyYzC9m1T5+OVgHPnpV29GXwj0+kNzC2BapaG
	 1MtAv1tgSQeCSPmBsW90BEULt8SNGm0CakRjaYCbabfY52uiLYg4XXZmankQ9EwZaTkDj
	 vGYt3lc/kCdQXv2ZErdk6N5JqCFv3LnInN+E+8hNeo23azgfhpxPA+LajdGtz2bbM/3mc
	 9lvzQv4VaZ7bJ0CWd/GFoYczsAqNjkIkE7PtEqAAy/4+yb/wfMaEqNWfDeV/EbpMe1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=mkBtbuct;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556EA606A6A1;
	Sun, 20 Dec 2026 19:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 556EA606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=mkBtbuct
Received: from email.seznam.cz
	by smtpc-mxd-5dbf88b787-cbvv8
	(smtpc-mxd-5dbf88b787-cbvv8 [2a02:598:128:8a00::1000:a11])
	id 30ed2c72ce199ed83063a26a;
	Sun, 20 Dec 2026 20:00:54 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797793254; bh=erIO4Xoe5qygnH0u7++j2cgixQ6ME2fIvawjn/84ZUk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=mkBtbuct7Qo0Gn/K65jBk0C6bUMIMsPQOewe1NXSc4q2ixAFQOX4fqO2DSVAq/eMN
	 pOz6zku7mZhMd2YsnqfjjFiqJHwR0kxScAgvxRgr+BLB3gHT5WEnzazrFQYD0GVpY5
	 jn/BegR7WpRItW/cwsGUBU+VaCqmqpQ/XS34hopwOy26kx5K0xzs+LWwXL/rnjpznS
	 2gaOroMn7G9dhX8L/Y8w0qzxeubrcYW6Xm/5VnRzQKQMEZXLUwKvdveI8y41aLcc2s
	 JDiBr9PCkSfvuJsxQHlEgXYvGvCZNVlgSEcrxKsIJ7tWIcvl7n4USVuGBnHp7jXI99
	 67dT6lxNPMGBg==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id fb839b3a-f808-4d12-bdff-16c11ea35f2f;
	Sun, 20 Dec 2026 20:00:37 +0100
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
Subject: [PATCH v2 3/7] crypto: mxs-dcp - Do not allow unbinding the device
Date: Sun, 20 Dec 2026 20:00:01 +0100
Message-ID: <20261220190011.313877-4-tomaspaukrt@email.cz>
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
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/mxs-dcp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index c329f275852c..bbef3dc53ad0 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -1265,6 +1265,7 @@ static struct platform_driver mxs_dcp_driver = {
 	.driver	= {
 		.name		= "mxs-dcp",
 		.of_match_table	= mxs_dcp_dt_ids,
+		.suppress_bind_attrs = true,
 	},
 };
 
-- 
2.43.0

