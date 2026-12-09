Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835288;
	b=W90Y5zUe7LrD8JZCwDX+SyVPRsCW/B1LBaerhchyBxeB2dxl5OdGdRrONra0TMeBMJAC
	 MSFnloUHeYknN+A81u5LkNVkQpfNvIKSooF3gzMl02F96ricZ3AvKntGFgAnKp2WqQhGv
	 VCSeZCKel+oHXCRalkVGL9zBZd/lR/PXpWi2tPSrz8Ry2xseG5a2QgLir4zKEcQbtd77y
	 FKc4DzBDhcwTAVZjs3uRLjxpgOiD56KpLRBmsVyCY6tW1oCm5KkW+oK7fu1qGl1jW1L9d
	 WcPRoGBOthxRZ14XjZi8CRTAbETmst+YjAwFmDTlyIQ8i1NJ0BIrKiSCzSjG9XydBYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wZihU5E//lao2Nif8fYL5es7VUSu94hyebAZmRmmYkY=;
	b=3jqa2/Up9r1NeGT7TL+qkyiCk+viaNnNbF7F+HFUXiuVbEQrJXWDIwboD/LgLd8eENEa
	 6sQ+WHyPqz+nEY1WpUJWDHR4KtoxfjJ7XeNARpPmePZkAnIFWHFTRPGFfy4r4xemtSDh3
	 54M9yIvR6BQgbLosE0vpuoj3HKpE3rKWTvqxeTfDOxhLRF6TP/ELtRnINc8GWPhkfNNxI
	 OX2G19K2SrmN+kdv5CywFrebaHH4JeTXkyF9jGs6Yk8iT45XwwZflJvngF5LCzYKRIXQb
	 OVLpCu4mLQnUinD9UhTCPlZvJeICUJSHAlmaaTVkVdF4x1VYGwWvCRBf/hwoJPiDhKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DMStGynb;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 884C6606A681
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 16:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 884C6606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DMStGynb
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa5103so655240f8f.2
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 08:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796835286; x=1797440086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wZihU5E//lao2Nif8fYL5es7VUSu94hyebAZmRmmYkY=;
        b=DMStGynbUnPMBtm1PzHvoQKRPUpYL6iNNWv3vaZrNGqt+yyS/ZLJw55XCxxuToulqs
         ZoNF7QS1GPyrijfXqyaddbyd1OgFiLEWX9mcdM2L+VIWUi//RjBVtFKc7UibOUO10szC
         Grp7ZbFrnUi2ljAKNNngJm+mmZsy5pIdGVPCN3Tk2d7nN5wc3hPz1JGmWXD8Nc9eaIE8
         vaPvdb4JsKb5QE70dnmZgUgwbdTeltByc3XDuPX1tIz0HNOBqGO+dIihCgKJQvsr9M0W
         yB+G7p9eYVzuPxdIh7cda/Hev1O6FrmybVQGfIHO9If+mqt62dyPXTYlJUznnXkFCqdw
         dulA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835286; x=1797440086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wZihU5E//lao2Nif8fYL5es7VUSu94hyebAZmRmmYkY=;
        b=dh4+HubRhB7+T+5JubUPZ7LguYnZZkcyP5N/VlpO0ZQ+t+mjyTUF8lI9NgBivpQIR/
         6vCQXyyGnrYOaPRe1iJLrbjGH6LYUZsE4X+cli/kjGLpqWUvYvJFXJtxl/HuDbxvUDY1
         EuBfD8qDuE4AyJV9SPQZVGGb7PVTwIuOVOgaHM1UDa7UZKTa5JjRLXvzXCkWDAWVWrvo
         Cr7IneAS34IGCFbveqq07mvWt1hKah061l7u1+WcRYK3SzDpUseCBSP5i+efFZ0r9ua1
         3Tp9ke+y2kix/pdYxmFS+fCrgVV5GRI4xoAKBVU2aF5lMCbtVxdEeWiSabOOfDi/b4YH
         0rpw==
X-Forwarded-Encrypted: i=1; AL+hErFx2m/EOGaie7Vb1hvs8c84TBju3ES04qOF7s/tKemOI2Xud64/JXNxZ/UIr5hcJCO8qTxB1n3BT3SwPk4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8a/oNoXRY6kDOvliScrEp4EaQj9e9Naw/8cHf74brNnR0C72X
	hOiKwBOITxdjTOKCAGLL6/8/UWgl6AuW6BkTIM/8VZjBUB/o8N/5S8D6Dt8ofYIu7xc=
X-Gm-Gg: AZFdTZewN3R5942PJ64oW5IL/UBjwVdWUE2eZsmAtMUsx/78ZTvrUAMQw8WvYuyp1uK
	GUt+dqsfMXSbFYpWQBei3YXHB/6/YQITDQYq14BGvuvfUFgBLPDNF3BCzgZUYtXzrRS4Mz3fWK4
	RhpMmk5n1e5Pc8kq0uVDx6KdJsys/A56UA43ITLTpNE6YBaHZk3CRwMnvVuiN3QoEUkUMsyu/az
	KaiLRJ1+tWUGnecOJwVwZvGctO1nMhzbPokAFTzvBNCcxiCnTpXUqyuUhintqaCh3HAvU/B9Xcy
	Rfk4yvLw7EAQU3DJwkd23MFQbXOaiR/+ab1JLeieBUE4hW4Y0aPaKLf3/CUnLR85avjL96nrDRL
	3BZk6Fj4q7sG8VHGyooQWVxapTna0GUIVWDwlcDkA9zFkyW7AsL/B1/rVgiG938SuJhOvBB+xLV
	0OVikOfd0f/0Rpfk7Apo/sVp/2YnFLSKobYhskUbuRnlCU0lzekT8KrINeNgc2A2RY5Z14Rf15e
	oTu6uyhGtAkJBYrqVxT9UaeX0Qlmx/nXDs7Wiz617DoLH9j0Y4Lo5xhnPuIMs2MqJGkPcoDLr2p
	OYlURc5J2eUuDJkZsO3Eu89LvCnqKFn8ZnqsNvzt63pt8ZU=
X-Received: by 2002:a5d:528b:0:b0:4dd:66fb:a17f with SMTP id ffacd0b85a97d-4e04793aebbmr5082017f8f.23.1796835285881;
        Wed, 09 Dec 2026 08:54:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca73ffsm7326509f8f.7.2026.12.09.08.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:54:45 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Iuliana Prodan <iuliana.prodan@nxp.com>,
	Chenghai Huang <huangchenghai2@huawei.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] crypto: engine - finalize a request that do_one_request() failed
Date: Wed,  9 Dec 2026 17:54:46 +0100
Message-ID: <20261209165444.627291-5-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209165444.627291-4-jmhautbois@baylibre.com>
References: <20261209165444.627291-4-jmhautbois@baylibre.com>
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

Since commit 6a89f492f8e5 ("crypto: engine - support for parallel
requests based on retry mechanism"), a failed do_one_request() completes
the request with crypto_request_complete() instead of finalizing it. On
an engine without retry support, cur_req then keeps pointing at it and
nothing kicks the pump: the engine never starts another request. The
completion also runs with BH enabled, outside the softirq context that
callbacks expect.

Finalize it again, as the error path did before that commit, with BH
disabled, which crypto_finalize_request() asserts since
commit 4058cf08945c ("crypto: engine - check if BH is disabled during
completion"). On an engine with retry support, the pump goes on to the
next request anyway, so the work that crypto_finalize_request() queues
only adds one pass of the pump, the same one every request completed
by the driver adds.

Reproduced on an Amlogic S905X with amlogic-gxl failing every fifth
do_one_request(): without this, 10 of 20 requests never complete; with
it, all 20 do, 4 with -EIO.

Fixes: 6a89f492f8e5 ("crypto: engine - support for parallel requests based on retry mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 crypto/crypto_engine.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/crypto/crypto_engine.c b/crypto/crypto_engine.c
index 3d07dd5de4fa..c644e20ef04c 100644
--- a/crypto/crypto_engine.c
+++ b/crypto/crypto_engine.c
@@ -152,7 +152,9 @@ static void crypto_pump_requests(struct crypto_engine *engine,
 	goto retry;
 
 req_err_1:
-	crypto_request_complete(async_req, ret);
+	local_bh_disable();
+	crypto_finalize_request(engine, async_req, ret);
+	local_bh_enable();
 
 retry:
 	if (backlog)
-- 
2.47.3

