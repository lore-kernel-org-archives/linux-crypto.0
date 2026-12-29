Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537968;
	b=OeVeIjrBkLg7DlnHdnkf8rKULIpv5IeJ7qfI5qcCONXKmOXlbNHL0POrHKB+UtplAUzK
	 199W8oKMl8TmBiy/WG/IvBH+DuULw73FL+d8jubJFNjc4ByGqS4lT+mtNSle3y5NxdWlq
	 5Y9zzGS3ZMII78K18X/SIrWJ58Dtvo7e/BTrD2l6iyqqnsM+i1tYyFQ2c8p+5U9KpuT1p
	 rHS6LoAJ/+HkbWD/8LuBlWVPOhmDsOUTPM2qpx9odLKHVYTOssY2jvCCtywlmIHUmpjXi
	 TfUou1Cu/+UNTEqNk+cX16f70cM8VgdLH9jWVHl43LQxXz7dJ5XlZaLMS+m4tF0VCiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=22v+j0+g4kqBysTrsbd8Vd/OE3ynvxT9WhJFFWKzcos=;
	b=AgwKtuV6grrFHrCZCG8Zw8cL/I0JoG1HL8+BS5wiOYUdmxQWKqeoTOKE6zTdF77iLHgd
	 uNTd+ELFvvXpH7ido9AzRM/drTAbIsAI1wQpIbL6JKmnl+MipwlyGOR08A1IofejMCRuO
	 oZYmc/qh7RdeNJNxmMvc6sy5lvoHjVK7JenBNv3G56Hpa+nmTlkbisnKYa9ZuzhkueTdK
	 m7jpxMSh/EmLB9iUs+6DNCEyILa2f0iQcUz86doymQv16/eEeSti2m5L6PCTSE6PV26jk
	 zTRCKP96qdgWYia9mSc+xb6LfdIpGYOGzHsKLBQBCFuAO5NAG2DGmIVa5RlHaUO68jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HomHZ7v7;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D6B606A335
	for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 09:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D6B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HomHZ7v7
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f13c94e364so2716637f8f.0
        for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 01:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798537965; x=1799142765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=22v+j0+g4kqBysTrsbd8Vd/OE3ynvxT9WhJFFWKzcos=;
        b=HomHZ7v7SgMvD+RQ7pKUBz85hGHl22YYHerob7bDZof2pTU85zJ4ShqBIeYA/Bmddc
         KMxb1rWhzLDjo/xFMXgK8Wnrz5L37PG3BFIhBCpJ7HHnrX7plAbPCzOFRqtxVT6aPrCw
         6tRCwCtnTnfPSlR6CwvqZVfAYCl4ZdcaBv0X66TDguBC3OORsXpijPzBdy/0R/S2CToF
         wiIgIc7TG0hgm2szIATYtFHlHC5auZHnFweTR40bXZlUFcEyc9uZ5mmcmZ0XPrP0dhYO
         +muZpacZMXSH6kyq5BJOhKEmUW9u7/Di4iZ0/h+sfB5OS3YIRk5d4N0DEr4BTgsZt8lW
         jSrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537965; x=1799142765;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=22v+j0+g4kqBysTrsbd8Vd/OE3ynvxT9WhJFFWKzcos=;
        b=L0ue2O76ZGOgihsTrsgwS5hq0ApKVSNn2SjUUxrObcvjZmlm8BdAWY498K8qJZcjyP
         igrxSFPdFGDHIQiu7Z8PTN5KbAJJ/fy0ZCHptFzzM+ULb2rs+7E95LYzHLGFIj1D+ixD
         M/jU8Wvhl1WypN7TFykE4K72JNX1Zppgs0NaijUkaW6tp+0kdpX+RuK/NW1MiJpoSpxZ
         rVTHcGBAJnp3M/3NFGD5H536HH11BhlxYFOqatV3O6/VzdaY2JhvmI9/1KNzKXwYFw3t
         XLI0VWI3s92FhOH7BFZybd0bbFZEib+sdo5uHwecc6BaLOsV9Nq97v2eq66xDURo1xtn
         gnjA==
X-Forwarded-Encrypted: i=1; AL+hErERngOPZW4fpzq1SVjh3/R7NwjIaeNV9lP3GHyLNmg0f8Y5pOQCMbXQZbpAGluV8TiJFdmlcl33ezpCY3g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQoLjoigqPiQ1+qwvbuS3HVloQz/6o+HsLgIafQOEsKi8xJ8s+
	r6RhUSW00m8HBB7NNILMv+8kXVsmjh+ps/sk9yHPTqRiqH2pZSFLm4lMAkzZaPzv4MU=
X-Gm-Gg: AZFdTZfEBrj2Bw8UGm/B5//5ZzJrpfXvbtYHwjqH5pbYgwfQmfB6BF0Xlh68EMyBMwc
	d5VV06Td8jONXk8Al60k6acD8NaPcQgyFWFjGpxQnRIzWfpzbIHgT30bxRjo8tWip71OTDbIjZw
	M4iM2fn599MAyostaT/chSEoEoFX7XBzRmGg+IwNxGrjGks2oIzfJbIxZraU1rvt6m++W4mD+lK
	BA5b15rIeWxHoTZiYRGPQnGFkV555I4qz81E5YSVoUdXEgcSEf6GlyvnEv0+mi1qeQPcY6YBKQL
	1oHrPPdO9BhGoKhe8zJ2mRuBo30AdXwrU1KViOYywR0SXxTw0ZqudI1Ou4HVatIyWFB1EaPwoPp
	jg8tgzX/cEPm+TJcXPxLFh/ERhcbGd//oDeYqtkN6D4/r/KpTOcBtGLDY5x0hvvsteN+3P7+amE
	4DSOX4vT21dejCPfiPsuWOLmp3Lh6/8lhuXLnGthAbh6wJYGYnUvPOLRWd+ekxP+lNAtLWxv6ut
	WmQ9fJ52/7mxcOXmcpiSMkrTIxPuF7eVqPL6mYMiY8ptXUVBfN0wZ+JTErOAPU09ZWre+1xNCcd
	S5AXl41/hCzguS60qqTkthUu6E2Qzn6vsbBFFZJjQhnrGVRMPCVkBWWiWdxRmbeZk/e5
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr312973775e9.33.1798537965499;
        Tue, 29 Dec 2026 01:52:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm560255425e9.13.2026.12.29.01.52.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:52:45 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>
Subject: [PATCH 0/2] crypto: omap - fix a probe race with two instances
Date: Tue, 29 Dec 2026 10:52:45 +0100
Message-ID: <20261229095244.299598-4-jmhautbois@baylibre.com>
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
Content-Transfer-Encoding: 8bit

Hello,

While testing [1] on a BeagleBoard-X15, I had an oops when loading
omap-sham. The driver adds the device to its list before the
crypto_engine is allocated. As there are two instances on this SoC, a
request can use the second one too early.

omap-aes has the same issue. Without this series, omap-sham oopses on
the first load, and omap-aes on the second one. With it, I can load and
unload each module 40 times, with lockdep and KASAN enabled.

omap-des adds its device too early too, but there is only one instance
on this board, so I can not reproduce it and did not change it.

This applies with or without [1].

[1]: https://lore.kernel.org/r/20261229084222.252318-5-jmhautbois@baylibre.com

Jean-Michel Hautbois (2):
  crypto: omap-sham - start the engine before listing the device
  crypto: omap-aes - start the engine before listing the device

 drivers/crypto/omap-aes.c  | 13 ++++++++-----
 drivers/crypto/omap-sham.c | 15 +++++++--------
 2 files changed, 15 insertions(+), 13 deletions(-)


base-commit: b4ad2021a7c1b66188b13649a5b6c10c13dd6f56
-- 
2.47.3

