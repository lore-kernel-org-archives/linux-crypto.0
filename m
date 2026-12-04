Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350446;
	b=NI/4/NStBUm8D/RPs3ufjmYeXP5OdBsArxrg9pnmz3xPF1EBQazbAy9wM9odEzPBoK/a
	 qaii49ZoR8vPCi7WybY+A0P3lD+OCZfmtqrNBlGmSeAl+pjUk+YGRQQPBghkD4hVE073c
	 mMRSIcJg9brm5sdoul+llp53mahB2i1mGxmCmaujH/ryv9edgpw/eipeH6akIca16tXLB
	 MZy0W+tLLXePdamV3UT+KM3noYNlAUoDwGEYrN56XQqw5E7q6wwd09DhTM9diafFTB2h/
	 YclI0PyaFa8y7LpWJmaIELEix4bzrU1vFguFlhx5gHxw63FVcySHrTWokImcB+UJFww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350446;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=l3xxJT3227cUJ9vk3u2v6H0gsUKNNcf1I0YXjOYX7Kk=;
	b=AFRqS2d8VGDqaIDMtnCnM30HH2EuTw2dEuWob7o7i2Fbs5kgLVGXPqA6ZsA4F9Xz+0BJ
	 SMYOe02OM8KEqOT/9MHbxCAYHobYlOJ+tglDciBTEqBVHCGGnW1kepIjmMal0tRqJJoR1
	 tupM/XjEPJpz6U0xSwkizvNy15sosU/F2oidw/Bj72fyAvd/mxfKEF6NK+PISVZMd4hy3
	 pqlC3fdeMQRQyvRMlOqV5HKilCw+8MOaAqTbnB4wrKs+znkPCohZUQYGO9GVNjm2QaFaf
	 wTLMSsuDf26yCPHu4wvvHxjCMM86rFueHfLTm0NKLE7ic1zSZi9Nf0DyTrYaewuSpSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Wck0yaA/";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43BDC606A32C;
	Fri,  4 Dec 2026 02:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43BDC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Wck0yaA/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=l3
	xxJT3227cUJ9vk3u2v6H0gsUKNNcf1I0YXjOYX7Kk=; b=Wck0yaA/oLdWuAu1d/
	23LHIKCsAGmbFY+Fe2/oUxqaWSFGs+SvIEE8BIpwo+VKFFKLz0CoBAQzq+TVvb8b
	s+ZKbA685KYFlVM/z0pYnocLO4/RRSBUcDthdox3ddWnNjCr1WT3J/he4pLEie8p
	oB5tB4I55NepqiJql620OqNXg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wCnrxOfIRJrHi7rMA--.54130S2;
	Fri, 04 Dec 2026 10:12:48 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Neal Liu <neal_liu@aspeedtech.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
Subject: [PATCH] crypto: aspeed - fix debug Kconfig guard in aspeed-hace-crypto.c
Date: Fri,  4 Dec 2026 10:12:45 +0800
Message-ID: <179635036578.74470.16637355587084242712@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wCnrxOfIRJrHi7rMA--.54130S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uw1fuw4fGFyrAw4rAF1xGrg_yoW8WryDpa
	yrtFWkJrW5JwsIk34vyFyFgF9Yga9IkFWagFWxJ3WUXFy3Aw4ktr4ak3yjqFyUZF1xZr13
	X397Gr43ury8ArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piT7KcUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QDPmGsSIaCnpwAA3C

The Aspeed cipher debug macro tests an option that does not exist. The
driver-wide CRYPTO_DEV_ASPEED_DEBUG option controls the corresponding
diagnostics elsewhere in HACE.

Use that option here too. This changes the diagnostic path, not the
cipher implementation.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 62f58b1637b7 ("crypto: aspeed - add HACE crypto driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built aspeed-hace-crypto.o on x86-64 with GCC 11.4 and W=1
(CONFIG_CRYPTO_DEV_ASPEED=m, CONFIG_CRYPTO_DEV_ASPEED_DEBUG=y,
CONFIG_CRYPTO_DEV_ASPEED_HACE_CRYPTO=y). No runtime or hardware test was
performed.

 drivers/crypto/aspeed/aspeed-hace-crypto.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/aspeed/aspeed-hace-crypto.c b/drivers/crypto/aspeed/aspeed-hace-crypto.c
index e7d3f611df05cbe3a8ed12f68f4f8e0ce0437b58..f73a46d36a760672ab38cea9dcaad6b3a9e966c3 100644
--- a/drivers/crypto/aspeed/aspeed-hace-crypto.c
+++ b/drivers/crypto/aspeed/aspeed-hace-crypto.c
@@ -16,7 +16,7 @@
 #include <linux/scatterlist.h>
 #include <linux/string.h>
 
-#ifdef CONFIG_CRYPTO_DEV_ASPEED_HACE_CRYPTO_DEBUG
+#ifdef CONFIG_CRYPTO_DEV_ASPEED_DEBUG
 #define CIPHER_DBG(h, fmt, ...)	\
 	dev_info((h)->dev, "%s() " fmt, __func__, ##__VA_ARGS__)
 #else

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

