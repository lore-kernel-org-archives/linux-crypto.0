Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994526;
	b=Xy96PWol4lQpmczFOezzZmRRvdmoxHxMGr9Ls9+fZLvDI+z1cjt7fiUuO21Sra5aywCV
	 gqEqx8WLOyv2/beBORoLkDud1ARmVgKcJGjBIs44Qf6xDr9i4AWid7NbxLHkbbT5++3gz
	 AuKFuEYieqHK7NMNYqkjXHrHT24T8G0jqqma4IEjJVktpNoIbg5QvYIRUq+kEv8ImPFpX
	 keF4q5UaP7e4M9dOpsI8KvwW8/G27odQSGuvgrUVL/mDqG6hlp7uqXF/DJrmV1HgPrGA7
	 bm5VoHiy82AChh6LsvSn+JyHRgV+vkE/8O16VDZukv3OgAQ6r2tGx8BdUtA01E2oqUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GGtZPChamkIS0EjyFQjnSabN0+tdjwU6OqU0Zc6YD88=;
	b=nPgAuXWDYD3y6TCC+FW4z30NxSng+BPRQOHtwiDiCXFU3C3nFtmftFhsM7tX7Nf2wHrF
	 VZeRF/JOhL1Z6FyYFs1/8Rc4cfwgrOCRflnWE+UBScAim/X+WRhNaeeR4i9xnfUleuk0Z
	 oRA3MMHYkNsEm2B2K8bmkVeWtmxOhUA3urM+wcNK60Yw9hCEkSHZ6DO2PXYiRgoEwmB4v
	 hq+fbuF9IzqVxVfAB5kl9Ebq6aN5rQz/dOsaMvpIGHK+6HG0N321nVWR+wF5wFJKfDtKj
	 hCO5TkGP5b/WSf+Cg9P6C9IA5dEE9RJZ11MC0yDW6ekfBxluMKmUDFlh6eXKIe578Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EuOBrU6G;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7D5606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 13:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE7D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EuOBrU6G
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb76bb36c7so766095e9.3
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 05:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994524; x=1797599324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GGtZPChamkIS0EjyFQjnSabN0+tdjwU6OqU0Zc6YD88=;
        b=EuOBrU6Gwmc4YyRO7ngEIBxRgFtnXhWPx2SJ/U6IoYiYkKaYh7aMlfkgvXKepJV+Ls
         LZuhVsSaR0eNeUagS9WCACMXZaPIzeW6zuQJsAQa3Lsr3VzWOEmT6hwVkgO0DmvO8LGQ
         7h1agvKWpX2v6POS4IUMAmU1i4eGhoHqzEzW6C6ljlzgslWFtj08/wdM08+vNOSsNv64
         B8UXD8+DfYXc6TfjTOsXfiIfw1rM4w+e16qH300W7weCtFZ3iKukPcJcj4gpZDrIhW/i
         bjrIosC6aJiUOV8xoRwljHqlr6ZYGJ82rMZ4B8a7VwcH+pjuP6qtzxl9MbfV9cXJ6zoi
         8a2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994524; x=1797599324;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GGtZPChamkIS0EjyFQjnSabN0+tdjwU6OqU0Zc6YD88=;
        b=aspX7f9W3YUvxGeO2e+O1NiGnBekXi/RsXHLI/nI2dqGXqfQWDAlIG0hzYj+n67+8S
         0WdccLUmm0cnvzWC2LVCDflxJcUcmVFAPXzYfzBA+KzUppEBrZWFAXyTxvK/UbEjVfiH
         Iii/WpUpd6TQKkxxBvdbXXIlAzOb1XhTbNuMMDs/aC2qepbMP6vgvVzSYm78L/R/Ihvx
         KErO7tipymgEVpklp8lPkITKAyoprfCiqm1ocDkAC0giGIssoxp+Q12QX6dCY0oQKxMf
         HG4kP9IY2joaoFVLXTTb0UjOIrdg1tPX9C/ORMoepIUKeUJbSPth68p7iM3sWEF4tBQz
         g2+Q==
X-Forwarded-Encrypted: i=1; AL+hErEhzFB1Wu1FxY0Quitt30pr4edikcMnRDM6TAX3LlrSTY1TnKQDrEjrVGim4JeDwTMFtKe/r9JrV0VcVe8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PPKI3Q6RNdmUJhpB8IW/427jEztJ/bynb7KyyVGRZydW1EOsM
	/H60xiCyN/kUH5WirNIjn0TuyE9NInj2Z4yBCCw2vqQrkwaiWWA//Byx
X-Gm-Gg: AZFdTZdy5aUZ/diHSDmfftItC3m0/J7A9OR+33ZiwOHXEkcrBOtLlmAWFMkQsYIpSfT
	PdcM9+1KS2YjIdlEdBKqlILjXFUGH0BITonu13G/0/27B2Sw/qqX0FjEmZPAkswL8L03SBryN3v
	ZNJK7DTrFhMUCi4XzQLYQ7qsdpJzgQyZeN6pGQh/5meroI13BHkxqowE4vxbiPJDeT76unI9NTW
	i1awY9i5L+O3hcFF3mdb/h/qclPl+npJxiX3halIEU6y4HGaAczlufmlOBgUfEMRM6W0nPDdR9G
	th2LLdA1mftCr1ndhO1+PDCPVIenpkfk9gOH7H5eEUGxnuZnmIqMjkdSqL1kXQdW14EAFnktjYL
	Iow2NSMKE2F/IuDL9NpJ/1g2vMzP3EgUNlpJ9+xyH7wyxSYgNWhAg6tfvgKtaG3YCaObSKay3OD
	Fscs6FW+E1dkD1D9IH8HrkFAVd4KWp+5fhMXve1vHhuI6zKeoE4vo71+P14gKM7gU9PsXD2t+lZ
	SJgCdseGMc64KfLN7QUKwlwrA8OvMWN5dGAeei0XzbtxjP+ZhNsQvYy2rc+QTvoVsLxy0y+vY1+
	JKFVmPGNrGP9Gw9BLGnWLHYdC5dksf5E/embKAlSJ3j/7a5OOeKeol6p67Lad7KHbNEDx0bpynv
	tGjUhfp+rD6AkysjOJzQ=
X-Received: by 2002:a05:600c:a5a6:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bc279e51e1mr32996345e9.1.1796994524169;
        Fri, 11 Dec 2026 05:08:44 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae66fcsm35032415e9.3.2026.12.11.05.08.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:08:43 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Declan Murphy <declan.murphy@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Daniele Alessandrelli <daniele.alessandrelli@gmail.com>,
	linux-crypto@vger.kernel.org (open list:CRYPTO API)
Subject: [PATCH] crypto: keembay - unmap the data buffer on error in ocs_hcu_digest()
Date: Fri, 11 Dec 2026 14:06:58 +0100
Message-ID: <20261211130721.54070-2-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ocs_hcu_digest() returns as soon as ocs_hcu_wait_and_disable_irq()
fails (interrupted wait or HCU error) without unmapping the data buffer
mapped with dma_map_single().

Unmap the buffer before checking the wait result.

Fixes: ae832e329a8d ("crypto: keembay-ocs-hcu - Add HMAC support")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/crypto/intel/keembay/ocs-hcu.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/intel/keembay/ocs-hcu.c b/drivers/crypto/intel/keembay/ocs-hcu.c
index 87711068d747..d4b1a8708a43 100644
--- a/drivers/crypto/intel/keembay/ocs-hcu.c
+++ b/drivers/crypto/intel/keembay/ocs-hcu.c
@@ -754,11 +754,12 @@ int ocs_hcu_digest(struct ocs_hcu_dev *hcu_dev, enum ocs_hcu_algo algo,
 	writel(OCS_HCU_TERMINATE, hcu_dev->io_base + OCS_HCU_OPERATION);
 
 	rc = ocs_hcu_wait_and_disable_irq(hcu_dev);
-	if (rc)
-		return rc;
 
 	dma_unmap_single(dev, dma_handle, data_len, DMA_TO_DEVICE);
 
+	if (rc)
+		return rc;
+
 	return ocs_hcu_get_digest(hcu_dev, algo, dgst, dgst_len);
 }
 
-- 
2.53.0

