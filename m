Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206264;
	b=MOpHkEcFx+Xz60b1mwHUihIDaVsQFlqtCY0eCIXq5644WPq3EXqF4IPQ8WytIzJvDcj4
	 1aU68RQbXVxIJwM/Ly2kG+FGVPJ6eVgl95aSWnAzaETg1soOZRTX5iNaOSnK1r+XL84hs
	 d7LmfPQ4Qx9gWkMNbADSYAAPXVcdBug7IsujoNgTF/MUuqIRmkYx7YhjmXAG2p7gdwckQ
	 xUFXshJBTtcGhJRuUAaayeeFNcB7fUcOSpDbBo8RtrWRRMJHHDaaeNoByCcI7T7TGIS2k
	 b5WPOX15/XaEAlNUNL65a+LysgjDKL0P/iOdyQmho4QILhNfVN3YaHsrwBWni1194gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8mNQsxGkniVmVWT5MIeySYxaKfmo9T0IkQ2SZa3JGp8=;
	b=0i6qI9xmlQMbXHoYe9F0hLDQOJc/DwyNz/4aYCqWDFqA5YqbFDDUqWHeIevc89YE6ZGE
	 sfgiy9OWgovkqhncQbWHDaLKsoQIhMnqK9wCpnIDubM3zyhFR6yGFtkPGbRte3yJdFnIE
	 gxW8QR7BTR5bResGw54b1nzeySZIBTi0FbeiWS3GmvhQOZz3M91Uce1dr2u5AJ7mDMPEP
	 iXfyu+/+Nm4ErYuIUfa6xsoQuhjrDC+5ARoXIxGkvvIczjc7Coe6J0ynffXJQxKbfUCwU
	 ofSGYvCe2Jp9vWSdjwgxeNzHiNaLXRPf2R54dMrpeDLaq/x3jQTqBGmCW92VzEzZJDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rpbd3QTu;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370F360A3813
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 370F360A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rpbd3QTu
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so90004615e9.0
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206263; x=1796811063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mNQsxGkniVmVWT5MIeySYxaKfmo9T0IkQ2SZa3JGp8=;
        b=Rpbd3QTuJBr9Zeofq6wyMZ4PE9KDslQHqgNX/cKRSGjV3gvKouTaKjyspzl/T3jwSX
         3OXJ6SfCyrQXXMTNcdS1SETGHZXZqjfO6b/ULcLAh6cFzKQKXoDfy825YIKGzI7PZbM6
         f8T0qXrfhF76DtVOFLjXLpYPw9QeMpJMJmMlE9lFNrXNNYiDd5PS6ne+feu/ExVdWFbw
         zRl2FRw7GyWyomJahLwd7VBwKQ95fkoqLP0YbRPOwqteF767qskWIEIZHEZJHWPgR9o4
         ZoZuztH80P/bgsE349NDftwsRoodwp1VvwPALAzscVQa6Q+WhzPgoG4RvUyvojOxh9YY
         r1DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206263; x=1796811063;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8mNQsxGkniVmVWT5MIeySYxaKfmo9T0IkQ2SZa3JGp8=;
        b=wBVGBo/EssrfD1nbAVzatAApNrkpc8nhoURS2Bbioc5KdFkRAoNvCkgOQsIP8TzhEW
         8977d7PyCBmzD4ffxLTHs4a5cXyveB9zYfuCuqAg7OeX4vf788B+2MxaYoi4QFnzLfi8
         aXzq9Q3QZtkniVgxLdlBNmL8M4cc+JCKKVAxgugWj9CepNd/NA/QbLpGLDZb4yc9VXcE
         ZHqBruWuha7J78yTyLtkYcvH1A4FOvh82je8ZRsG2M4dmjOCRYp9vOFfqHJhhpLNE5yy
         Tp18JG4K4xEwUp7/vQZyst026JjReNiaECZtBlLeJGRHXoav60Zkxu4+SkEYsmOSQXzO
         Zt0w==
X-Gm-Message-State: APuU4Z8eLngh0e6HN3sw+atN04R/HDBQnZE5yUZkXKzWXKkcfiXNSarQ
	28KZNk/ooUTf8fR/utcbYPnosVJT6a22hXEtfa9pPbIID2AzWg138t6A
X-Gm-Gg: AZFdTZcZg3wZ8bQ/grTFfr1xp+PX300NMw6gbf9qXdT34OqpHnGHHq0dXbE3E3zT+8K
	CMFyb7fimGKklACVMwlUWGDhuT+DQxKj0OZnACzSztxWY4JOHnWvtq+2v8cvoIYcj5PiOHNLzHY
	Etxykl6/+FE82UYsEHm6VoKU6UvKj7W6fRjb3ae6wAFf1uGBLNr/eKpYViSotkjqsgoeZ0PlvVZ
	9QRV0woJK2/hquK2N8aXSszgA+CLBqnMitxUBPaCJXL/c1wU45s5gzBB+yU/ouVldzNtpVLvLAr
	Q6IFsSv2EJMpttgyM/cY9u6jgTfsfPbEimzm1ygkeLyHAoN2FrldHIAhQq1UxopeezbMX0Z6uBl
	UgQuNGvlZMeyxabWUlDan/HkyWkShWsk/lP9++xZNoTcPo+JxUF2AA/dQtrR8qykm092cVSHI4h
	9UMTMEaZBF6Pc99p2vFgx7M14MdkkOY7duZJFlhpwXmE0WjBpQCaITWHGXlVxT7S2HXgMJHZccS
	ZAllO0NVeuuqXjKjuEKXv7sAcntT9XfTYZmhtBUwnKJNwLJOPdj+8iua0b0E63y0ybhsNj7yXvk
	HQSU1g1Vblxqv9rHnBT8fPEyvMfdWnuYgCOfyrgL7yY0GQ==
X-Received: by 2002:a05:600c:a15:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bb88938a62mr798636615e9.28.1796206262628;
        Wed, 02 Dec 2026 02:11:02 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:01 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 31/35] crypto: amlogic: clear algorithm pointers on unregister
Date: Wed,  2 Dec 2026 11:10:32 +0100
Message-ID: <20261202101036.116145-11-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

meson_unregister_algs() left algs[i].mc set after unregistering.  As the
algorithm templates are static, a later (re-)probe that fails partway
through meson_register_algs() could unregister entries that were never
registered, hitting a WARN_ON() in crypto_unregister_alg().  Clear
algs[i].mc once the algorithm is unregistered.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index d11319425d5f..a464a8b76211 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -212,6 +212,7 @@ void meson_unregister_algs(struct meson_dev *mc, struct meson_alg_template *algs
 			crypto_engine_unregister_ahash(&algs[i].alg.ahash);
 			break;
 		}
+		algs[i].mc = NULL;
 	}
 }
 
-- 
2.47.3

