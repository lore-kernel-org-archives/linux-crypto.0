Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042072;
	b=beYzYcf1tRlVu7L+Za7E3jhlGsnoiJUrhhcEG6plt51JPIR+8uoQbRfWUREtVm5maKMw
	 /5RytT7Mx/g5aNLHz3tgu3o9QZUzZR6Y+3zgsQrTHHN/M+dyYnzjel7w0c9zAUVs+GNs1
	 +iH+I4u5y7esB4FiVOlDMo4UnLMIP5Iy0rsHkXyURKEJBRIyvFqx3JZvCgpmBJdKrKhJv
	 FGTBnUM8sA364CoUAbIf+UoSFH4mt35t6sZTJnl/OkPHr+BE/03q95BIsohhrMnhqzJfA
	 2JCrHj1eD4eDNPuIlul+pbxjVpuI0jNoaZS664Tt3thYWSNf7pX5Ww/OJXg6G4CDRFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042072;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=TnTaEQSSOBSF4P+YgdosdfutyD7/zU+CiA2UldXHESo=;
	b=Q/Oqac1JlY6KkjDyc6JwXyPI98RO0lCMfRdnd37SIA8hRGgfg/0JaNQnCIgfTtOuVKQ1
	 lwKaRIzf08j8DgK72PVhw556fT+j6FjU1bL9rB9+z59t5P7uohoLAIe7b3tehTD1jUJGw
	 SpevPsseT0kUVOdxZ1MpxlXdf+64C8X1sPBZTgc4JOuBDabaD3yzaPp8Bg5Ghm9nJNUIO
	 j6qduSZ95uG0sJnCn76Y5bkuUIRrNmNTAXR/Kyw0gjoIm+nmnUuEHWZEbknjxs81W0+kH
	 iYPnSEpjtf4RJJeHmrW77u+pTuvOnebf1hQDp+0OAO9ebQ00Z8hwsp64bkuLTG4OD8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MxVHam70;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11039606A31C;
	Mon, 30 Nov 2026 12:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11039606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MxVHam70
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Tn
	TaEQSSOBSF4P+YgdosdfutyD7/zU+CiA2UldXHESo=; b=MxVHam70UDEurspFnZ
	Fv9rDYE4p3wrc3wbpF3TJOeSYfIsFx4WOAm8/LqpUHIy0UDjflucbi/vHIHkC1bX
	+o6Hz79LDgRVeOJAuURPnG+iyhMCs0gVqE/RVbwr5f5yO3XTTbrhSj1FhBMqFSvg
	1lzkcEt3T0hYbQaj3IYLxgYYE=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgD3wTYbbQ1rCAmtJA--.44769S2;
	Mon, 30 Nov 2026 20:33:31 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: gcherian@marvell.com
Cc: herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] crypto: cavium/cpt - select the skcipher API
Date: Mon, 30 Nov 2026 20:33:29 +0800
Message-ID: <20261130123329.72253-1-hppiscas@163.com>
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
X-CM-TRANSID:PigvCgD3wTYbbQ1rCAmtJA--.44769S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKryrZF17GFWDJFWxur18uFg_yoWkurbE9a
	y8uw17XF10kr9rG3WqvFW5ur1Fva4YgF9rAr10qF1SqryfWrs2ga42gF1kZryUAay7WF9r
	Zws29r1Ikw17GjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRRbyCDUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7ht-SGsNbRsCmAAA3I

The CPT virtual-function driver registers skcipher algorithms with
crypto_register_skciphers(), but CAVIUM_CPT does not select the
skcipher API. A built-in CPT driver can consequently reference a
modular skcipher provider and fail to link.

Select CRYPTO_SKCIPHER from the driver that registers those
algorithms.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: ac0d3d130f90 ("crypto: cavium/cpt - switch to skcipher API")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/crypto/cavium/cpt/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/crypto/cavium/cpt/Kconfig b/drivers/crypto/cavium/cpt/Kconfig
index b987405..5add6bc 100644
--- a/drivers/crypto/cavium/cpt/Kconfig
+++ b/drivers/crypto/cavium/cpt/Kconfig
@@ -11,6 +11,7 @@ config CAVIUM_CPT
 	depends on ARCH_THUNDER || COMPILE_TEST
 	depends on PCI_MSI && 64BIT
 	select CRYPTO_DEV_CPT
+	select CRYPTO_SKCIPHER
 	help
 	  Support for Cavium CPT block found in octeon-tx series of
 	  processors.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

