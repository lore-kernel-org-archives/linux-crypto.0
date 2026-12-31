Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696311;
	b=UKORX5q+OGk6hRjMnMyL8W3ac5sl661canD2FHZPAp3aQp3p6ynw+PQNhp7kv4730i0g
	 jk4J+/e17O9iiMyR7cAU5oZdX1dtPDAaf0CkjWx/bEQtAqtYjUWFscmUN0TOE8rFRr6z3
	 PJ68NVP5kuvGop/NGFEU1eQDm22qWBuWzqI7od+/OBB1X2uR82M8nhv6jAsUlgLwCqwxH
	 bNqi1THYRIMVhYYnOyD8JiSxq8KlJ5efdmJ1isRqnW3iJi8fLRZUsWNd2YNOvoLMcakB2
	 Qb5vsJcMzZhnc+NOxpp3p6r+M2Y0uTDHblQ+oOAAqf4hEZYygRYE0118v6TWQVfZQqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RRCTGZOSQaLCzjxO/yX3A3daJQikVX76Hu63k/peOHA=;
	b=3apyrmCIOB9ezUbvzc5F+NL01imnxIM8+UnmvzNfeDnvSdPtdIXpNwE+HEOfJjD0KWC7
	 oLMh7QQ5yeYdu56zazHyDst181wkh9cTiiC6JXlT9PVzoEk8x2Taf1YB4Ed46y0lP8wJO
	 0Fg9LMSMtzpDiZK9MrmU3739FIlAj/yLXob9I0p/O5bsNSc0uC/b0do5WuBD/VpktNRNo
	 aOOem3wbF5b4xJJp4LyNCYHUS7fW2M0tcmQwUYz0HUNj8y1Hvb8SaXkHfuvxQ7CvcmYQ5
	 V/4FtaS/N1uZUGYrPIDqbmSyWRbZDBdHtwBY8wjvyPsHwCKx9vVRHRbKidSRAC0oTyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZIcfsagm;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC20606A31F
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 05:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC20606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZIcfsagm
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bca557f9adso1343095a91.1
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 21:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696311; x=1799301111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RRCTGZOSQaLCzjxO/yX3A3daJQikVX76Hu63k/peOHA=;
        b=ZIcfsagmRccxYUIKTTlCsD8n9VHxwCgxxp66xRRVH66RhxBMfqePGTT0DtWE9nKFIS
         UXOHT2ALbIr4NG+wEGh3Gyi3eSzB6yvkEAQRZh+e8NNH/zmAPfW7gN6P4D0G9zfpEiXt
         hHaYd2cfgiRNQasILo3sB6q/cr3rVWhRwN3+ghdNfWiYb5Cuo1ARu0Ku8HDzrCmy+fOa
         HqDHzHetsEUVS12RN60Q6ZCV6+b+FUffnLqTcDS3woxmtHnRHPmszeIErGnFKtCSWbM2
         E7lBO6e9g8HbUjVbqpYjaKwELpnNqZuaOKp9//PcPaO+g6tBlDAvsu9/t2uAjq76QSc3
         /5GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696311; x=1799301111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RRCTGZOSQaLCzjxO/yX3A3daJQikVX76Hu63k/peOHA=;
        b=mAzaZU5Dv55WD2XmXYgVK68IBT7EtRFEq1LXXenv35bdLjbkdH8tgosm+zrOvhKoPU
         CtuBv48oHEzCNmAAoO7HvXPb5D4eDCdtJ6Hw+qNFBXhfHi+DcQGJo4VFXruKFbCCj3j8
         QhH59M8HJix8LxcA7sJCKwwMChDHIeoEbsFsicxJz5lkb1MC9766PF5Guw/JqDjaX24r
         wcxI8tg0PLe9inxkBzyBxMHEErqyTo3E8h8WsbU4HEqnB7lXVi9iSLzwIb2/CvlraRzB
         KxVSttw1M1hTn0kuYbb0vQ3OdqMW2uoG5L47UeyMxuUizKBAm9NPkQwvr+QOorxqc2dQ
         NGUw==
X-Forwarded-Encrypted: i=1; AL+hErHm3lRiCt/SsQS8oRuOx4MAfeWDWFLjaEdu+GHiFgpFbJ5wZNGiAaVm1VUUcbOFhj9EiwM/Pg6vp3N0OFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHR7ZkRkGlapSyAe+jLxHKm18sATn/haD+34dXV9VcKgi4QRLYh
	e8BpjjHnalJj4foZ9Ri7me5t0gDvA1tPO9D16V/LGlWdZDGHjQbytmvr
X-Gm-Gg: AZFdTZeWe4tDEVCaghSfWvlVyHyXFVFdxo0HSxZMr+f3qGXOkLjFRp4bsPDDgnwCtdC
	RmnYLt6Kt0lMHSbKbrtmcsAqs/763v9q4S7ecLBIe6qnfwoFdSVKG7G6eaRm8Bu7T1exVB7W2Il
	9XqIHk0TryOXtdoUcE9N/D15WGjdzXYDR7XRkBwMi0SmY78SqFr0EEvRGUT4tpb5R/AH/rIlHbD
	YRGUEXvL97MsDjLZuonszDvJ/67oTpuJFbKcQpyTamKq7K9JlaaZvwm0V9W6vqoUwq1Q1ZrRQyf
	fiGrb5RztcMfRvBtt2VarbkphtB7Olw99SQdqAOlH6vySIuI+AMBczNnMuet4KcmOE9SwOgizwV
	+4P6qYF96evMzZKJmFDBoBdqdCS4FK7kBBOsEKcJXSlpQkrl0M7FlAAu7nR5Uv7yCXeiumL2b6X
	yBN9UhtqYYZi9gcNO9u09dKPTedLaOjAu5TzYjKJT/y5iWrauG+PUf+lhIfbZXq7BVn4QJ+6I6P
	G8GsQ33BoeMXGqcl7zWTWCDvFkEgBhBZF+tsyLJdi4szK9+n0ZWayW3E6zJiDQPpbuWLqcvmiiN
	1jsEqDt9RdJdIUH2jO3J2G9aU4YAO7kMAJc=
X-Received: by 2002:a17:90a:c097:b0:3bb:b5bc:ef80 with SMTP id 98e67ed59e1d1-3bbbb450b1bmr15362663a91.14.1798696310685;
        Wed, 30 Dec 2026 21:51:50 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm63618791a91.0.2026.12.30.21.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:51:50 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Neal Liu <neal_liu@aspeedtech.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] crypto: aspeed - free IRQ before tasklet_kill() in aspeed_acry_remove()
Date: Thu, 31 Dec 2026 13:51:43 +0800
Message-ID: <20261231055143.2176681-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-293000@kernel.org>
References: <20261230153458.1757591-1-0xbeac@gmail.com> <sashiko-outbox-293000@kernel.org>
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

Hi,

Thanks for the review. The finding is valid:

> - [High] crypto: aspeed: freeing IRQ before crypto_engine_exit() breaks
>   remove()

Agreed. aspeed_acry_unregister() only stops new algorithm lookups and
does not drain queued or in-flight RSA requests in
acry_dev->crypt_engine_rsa. Freeing acry_dev->irq and killing done_task
before crypto_engine_exit() prevents active requests from calling
crypto_finalize_akcipher_request(), causing crypto_engine_stop() to
stall for 10 seconds, return -EBUSY, and leak engine->kworker across
devres teardown.

In v2, I will keep crypto_engine_exit(acry_dev->crypt_engine_rsa) before
clearing ASPEED_ACRY_INT_MASK and ASPEED_ACRY_TRIGGER, freeing the IRQ,
and calling tasklet_kill(&acry_dev->done_task), and switch from
devm_request_irq()/devm_free_irq() to plain request_irq() and
free_irq().

Thanks,
Yuansheng
