Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660905;
	b=W7yDxVeDfHPb3yXxSBi0Bndah9Kp1mkBP9uaMq3vtnYGboWIYQ9ibR80Msguikq3H9Zt
	 +FmolW+u8hb9LQ43goyPQI9eMjIiWKNRUib5uHF4wDxYdlC5KTCn1WO7G/h7boofzmrP1
	 sDRXAT0jTT/VPzNjB91vkcqpPoBQZUlDnb4Dyp7IfoKYLk9PCPUcu+huUzZCTVF1LXiGv
	 TtogzLlr5RlOZlfIE9zW2zOJFgy0m6HCUXxzSbSDbk1qLSqejcp4a0AjQ7XNuxCYTCP7b
	 eyOCrmTO7hRiXXo5QmO01Zly9q/r8KmftRI6wYgldVbaYq19u9XzI2WtqM6Pk8bu8Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=f4gauNJIoFtuh5lFUGanWA7X7QqMBjoUDFr+cZ6W+nU=;
	b=l6zFLLpWQRy3zFdYW4V332u1jsPh3HHVBdotmx/VOGrBWar226+VAq1NwPv5dGLKNmh7
	 BjtncOA3rzA+BqYbHNggvhNgGaw1LvKgdhWY6nAtDtSswR6JvHgi8DIsT28wzyMSEOBlP
	 A+d+HyB3TQ/uExWBozp/26a0xL9K+y4XOR/htItvULVIpGF12ma6KPQ4QQbszq9LHW+rX
	 rDZgTeGHNXWjJ+/+4Q7kpZ3yERYgzWgqTG5zfyVWMJvDL49c5ar/cMkTsdrthCTkTYqf5
	 akkfTrvAELyt0wao53+eezYMaqAoheHkseAkqrnc7pWzqRVP7H/B8wd+TvHhYuDEEMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=m9TdsVSM;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBB1606A31F
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 16:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCBB1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=m9TdsVSM
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c527383d51eso1720266b.0
        for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 08:28:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796660903; x=1797265703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f4gauNJIoFtuh5lFUGanWA7X7QqMBjoUDFr+cZ6W+nU=;
        b=m9TdsVSMZZf4pm7NhqXj5kgKcUX8tL9jYjNPTnPYzcwfegPCmlbS/iIDoECNtBt1/W
         zK4vTpwChHEJtLuTywFIEwf+whh6yL2dyyvj7EJv68YLr4pqpCNPJRtalBgEutQ+ZSgN
         bgkOSskeO2VD6hDyDw4P2PX3KiFlJ0UCpDnxVPKqs5mX3hsg8s8Y8eV7gG6dbkYMe6HA
         8hOGe4omjmT1jbM5TMr8OwCeweCj/BiGEVfNcpQbv7kHSbeMTFh3IDJPXWOoLz4QW162
         0VsGSK233/o2+axchnsD6V1IQbUhqUs3ey2q9y8kjdLVKqZ8h/mcb+ZHwEHlCM1jOKwO
         K/2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660903; x=1797265703;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f4gauNJIoFtuh5lFUGanWA7X7QqMBjoUDFr+cZ6W+nU=;
        b=AZR5ybAvLhukBmskFFIrC1Uez2U9xL+Ogup6MLgIsJinJ6t/ENizy7sd34wgZ4UFDb
         5ku+3z3JZ1MNqQXe6oottKl/Bs9eBkujpTdPwBDKUXR//5MdyaTUHtsnmlMoaKPyLZT+
         bQaPF4phm2/I5+lhyFzSfIOSIm2zjrn1plHlIO5b5ATnyPj/xwDL1PICHJtFWzl/n03s
         r68ySI9C7inJiD3rPJhstBdVpO6BUxtWRus4EOZVFbHNHEm0HyyGoHj+fXQVa7aflQY7
         BM5Qg0yMq4LJJxal/GIrtohBQi0pyq+l6cq2ia/+DWjwK/g1RQOYmFThVU7Ac8W9q6wS
         ls7Q==
X-Gm-Message-State: APuU4Z9h7bOxqfRfOu2QNnp/NYNwuwX9SCwUXa1b+HiI73OZL8nrwx+P
	HX6vk2D9QSejS/9q1u2r6vM1HU4yHRS7g4HcPQTDiuCV0efX2Kg9liQ1jKyWozM8t/o=
X-Gm-Gg: AZFdTZfJzU3Qi6oZ1VUpyyvco3ew9sXSZ3Py5FXWA8U4zHYPKsrexhPHH6fG/VNXLlY
	5WsIJcteP/cZS4zYpCvsn3cUHadLRz4px7w4rTRSR514r3Lk7agMkGUIh821ZwWcMuzvAVUUvyA
	Zlz0tFF3YgU/OUfcJ+g26dzQ020EEWGs1CxmxywZTV5pdlMJ0pTx1WQotbloUFzVizxfKNFfuO+
	wDuk1DhEtA+aaaMbWXDzx3CcyFGFO6L78Jzdw2d1RIONoZn6aOEXoMTx9xN8xFVUP39rLY7uzxz
	aCAtyIwy79GReZDyOKeuwbEUj+3mGLNVghKDBULWZcEOGQ1BclxngSsSLb7f7vguwm1c6jG+4mb
	cS4XyVoB0y//G7GsMwWv5hMAyWEwVcyKy9PQ1IQuDSLwngEoIvbVFGjnIsDaeCJ85NZuJp9UZ3c
	9w28sqBGpwww3ZjJv6SgAi99FL5/PfLKjw9YKjCZnuCMZ4zF0woZIf63jhQPDXVFZVqMpOSY32d
	uwxTQg+PPJVwZnz7SDq7/tI4wjMljUW98dRo2WIsJkrp2vBX9cKL554h4ol23q1rUo6HUOk6bG2
	To6YthSHmkAEotqGtQVmBBdv22yi69N+qjmVKI3Dnp2OxvfFK6HfqYGwN6omiVrcOsyL2oNdGvY
	=
X-Received: by 2002:a17:907:1610:b0:c55:5c5d:f9c8 with SMTP id a640c23a62f3a-c557622e11amr6150466b.0.1796660903332;
        Mon, 07 Dec 2026 08:28:23 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d17435e113sm25518611f8f.52.2026.12.07.08.28.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:28:22 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: =?utf-8?q?Horia_Geant=C4=83?= <horia.geanta@nxp.com>,
	Pankaj Gupta <pankaj.gupta@nxp.com>,
	Sahil Malhotra <sahil.malhotra@nxp.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH] crypto: caam - Don't include <linux/mod_devicetable.h>
Date: Mon,  7 Dec 2026 17:28:16 +0100
Message-ID: <20261207162816.944370-2-u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=2241; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=blOQ/yW6kK2mUPFs3Sw6NnAiZ3jsngmdc82A3Y3TUYI=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrFt6g4zV2JmXsjJOMnnFKmAu7hNITd5qLF84pX nOde4NMZI+JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxbeoAAKCRCPgPtYfRL+ Tgv6CACcPpIn5dywSEMH0PwpKx01/sltt8bpx+Xz7+vAUyzUXDDgXKsTSTdSvcQ5mmgeqf3ybvE 3nt4m3mNMIK9PNrW3YF6cIom8Pkwnc534t4/2CrcsBBovADtLDx5W/6s1oCZttSFYHVQNn02dxh 48G+lWO6SrQofRiapBQy4ZqZJRpqAYAVHpNvrDboJ4rDtbGfq9SL1w6zTxZT7hx+Whw3pUXCS+y Fg3HfpvjklBnkd/NYZoYRIAMpXZt/S5UCdX5JBAGEOEDI++8037X+2mef8hS+CLorem/+mwEtJw 58TJZ6IpOEGZnnma9SvgcQQC/xWp1XldhQ8B1zT1KF5OiuXp
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The consumers of "compat.h" only need two different *_device_id:

	$ git grep -oE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxiliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_service_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vchiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_id|zorro_device_id|cpu_feature)\>" $(git grep -l compat.h drivers/crypto/caam) | sort -u
	drivers/crypto/caam/caamalg_qi2.c:fsl_mc_device_id
	drivers/crypto/caam/ctrl.c:of_device_id
	drivers/crypto/caam/jr.c:of_device_id

of_device_id is also provided by <linux/device.h> and
drivers/crypto/caam/caamalg_qi2.c includes <linux/fsl/mc.h> which
provides fsl_mc_device_id.

So the include of <linux/mod_devicetable.h> can be dropped without
replacement.

The change passed a build test for arm64, loongarch, m68k, mips,
parisc, riscv, s390, sparc and x86_64 using allmodconfig and brings us
one step closer to the goal of removing <linux/mod_devicetable.h>.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/crypto/caam/compat.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/crypto/caam/compat.h b/drivers/crypto/caam/compat.h
index c4f79764172b..9656b05f5fdd 100644
--- a/drivers/crypto/caam/compat.h
+++ b/drivers/crypto/caam/compat.h
@@ -8,7 +8,6 @@
 
 #include <linux/kernel.h>
 #include <linux/module.h>
-#include <linux/mod_devicetable.h>
 #include <linux/device.h>
 #include <linux/interrupt.h>
 #include <linux/crypto.h>

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.56.0.rc1

