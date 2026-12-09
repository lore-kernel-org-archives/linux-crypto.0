Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843945;
	b=mT7Q9bUZxpYsbKQRVZHriWxAURbWKdyo4TbfNpegYSvR/7JBL6cDUu5pQ9CydFlk3NeA
	 fjE9hb0f8BvK96b6BCopK4iUvQW5Wfro16tp6Wmgu3Efl3RrMQZXyNaUYBnOHAsCIa8Jb
	 xj3qlNkUgO6G1voeO4JsMT4u9oe2JepONc7QPXK2cNYdcNyTiSBGKzHXio+hIW9ROhhUO
	 NXCJwIGF+IzlFfz7OwnnnqDAvJI2LcDIVTnWjgrXPrbZEbEZFSYhdyw97dhGrMmX45FB5
	 s32BZuHSRMnzc/fRGEPm4VRR9TkTzCGQ86CieTN+AnhfX3X9qdNGQYdpulS5VsPxh5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=l6uz/IjuB84a5p2cPsc8t01uXIgAEJaswkAj6OXtQHI=;
	b=Bo/L9HoovagKkSAMzDQyrlSkjZfJdcY0J0UnkOpSskRPPz7QBcD3LDBM0JX0RG7cL+O0
	 wyQYYJ/ZRZs9gAUxaOlpX588KIHaHY8nc3hxP1IUzkwxguz27XFcSYSECzVek+4rSLKd4
	 el/7LWbX2VzSxJB8FnfOuiG+3yxSONNJ95r+dXQfjy8u+2ZEde8N88dF+vUm/JM17dl7K
	 7qhPCAQBkIhoU216iRgkUFI9+f0SqRvxjPJ3sJlB2pMuG/p3P/cOGRaKJAaMLhLarulvx
	 kQlF2lj1WWeApLhPwG9+sbzoL+3cK+eI9Mc7IUi8opvIs9/Qlyf4itpII0m5yKctb6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2SsaJg0;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D01606A6B1
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 19:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D01606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2SsaJg0
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so1062665e87.1
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 11:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843943; x=1797448743; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l6uz/IjuB84a5p2cPsc8t01uXIgAEJaswkAj6OXtQHI=;
        b=R2SsaJg0c92RKzxJG9Le1EtWR8tpm1t5KqvapjW+7ZL8j5+Rz7PrnOGMMVe5bEpjW4
         Qmfura+bf6jTOa/DX7TdbstL/LSHQVzFpuwcT9UJDToDv2kXePQxes0XnEHGQfQJ/ZmC
         THLLU5+BQQInlxf9GHmGutCU/wHVLWocW+apblGop1ExGExmaE53/cwgRp3nIQ4qKPZF
         9W5dehJ/4M8zXsh8KQvhtuDzoOc8QZcf4vJ8z0Mp0D2Wg475CNO5K9OylIfZcygTTSlE
         BGs+Z4FFVStl7a0wfsSBq2PKqDyxBdBpGVQcJe9JWGXQ3yEL99ZySuXQi9/bjozVUpmt
         3O0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843943; x=1797448743;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l6uz/IjuB84a5p2cPsc8t01uXIgAEJaswkAj6OXtQHI=;
        b=r+Reog0PRw3d2/fqHD4crWZejsf7a3XpCAOCYcz1F0Jik9nypHxroRDgT56BKev/Ff
         mtIyyUGgueNcdo2XdrGxfGnnsXH3nxd7HdFs8VSxcPVM1E+UnSO9yumvmoFFFFRBQi1F
         2MtX8muvoMTfWEPAL0lPeZZeJzYypFSyipFwIG25kHnm2p30fiYBdvvt41iGiygUGVce
         5RxkXystO1N23RKGMKEbDxaycWjKC5OQKV1ddog8kWT6BwlgDkEPX4b8PHmhnsdoX2Tq
         hhYCOO5PtJMWRm1ED5FwH5PkCoHlpFuu7/2j8sWn6/VB1OFNKXGLdvGkaTTXto5sQPs6
         UkWw==
X-Forwarded-Encrypted: i=1; AL+hErG7rVM0Nax05ON3UT34a6sn+4wLbPhRqexAfIVcR+GSr8yME+eI/jLXmLH8ultSTubUpWe3nJZj6AsKMGc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwjc4wZOP8kuonkugtgDh5dHnOBu4sxHSDw6qlVcjVGDpyngk/
	e4zGm6GrDdYmIZPnuzLJ3Miox8tX5EdtPPOXrp38KZpder0ib5tTsTmrwbVZ2U2OcNbucA==
X-Gm-Gg: AZFdTZcRRsmtKzfawGWP6jE0+GpvUcz3n735NaQ+tncipczw781+DzEDDiRUtxSfkGW
	Kz6IkRSRjrtmGhxktJpau3mpfg0b+avi9+H6PUIqSq1iyYIA+omwnj6EA73toMXgc0R9dxdVN/J
	WK+ZDaYwZ2v0DMAQZQGM8jJMtXtX4VCMN0cYQo64GEqj3ggS0hgvYh+1fZn0PwxeSDDIH3HhLs+
	gPnjqU6p3T8RlOyQthjFL0CHUgakIQDqO66+ce0oLSmXxTnojlaPPjRGBeH8eBy8gbYJ/DXtPZ4
	V4FPR7prL/Z59OSMPzaYWif/uZHCzAJfRTWhsxWJxqR+g18LQmyG0jQDBHzaOWEuro9O9fu/37k
	jvxMO2Zx65aMTtcWReskCAgrrkvvoU5/9rea4lJLQZMca+o1pCWHTnLQWkLWtX0NOijGc7nwUkg
	4Xq+TW4X/bqd/NEfeBExgniTXujidZQwHsbKA5cD3uEV0XF6mRTCNRQ+M1E1+ZZNdVuahYxysSh
	pJJOVqxOZiSXp0rN2QGtqH74khJO8V052J48IUvjiR50nJgloZMOsleUaaBSqlgRO3NPQevWZrn
	PRCqbCJG1pVgHPwLl7+4XYoIG8iknAuyxuxiQgTt8IEoJbkaidsT5BU=
X-Received: by 2002:a05:6512:3407:b0:5c3:9e64:6e51 with SMTP id 2adb3069b0e04-5c3b49f4f35mr930658e87.2.1796843943102;
        Wed, 09 Dec 2026 11:19:03 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4468e43sm739267e87.9.2026.12.09.11.19.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:19:02 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Olivia Mackall <olivia@selenic.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 22:16:11 +0300
Subject: [PATCH v3 3/3] MAINTAINERS: Add Cortina Systems CS7542 TRNG support
Message-ID: <20261209-cs75xx-trng-v3-3-e53888ee6ed0@gmail.com>
In-Reply-To: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
References: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Route changes to the CS7542 random number generator driver and binding
to their subsystem mailing list and the platform maintainer.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2b8..46d0a5778a38 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2949,6 +2949,13 @@ F:	tools/perf/tests/shell/coresight/*
 F:	tools/perf/util/cs-etm-decoder/*
 F:	tools/perf/util/cs-etm.*
 
+ARM/CORTINA SYSTEMS CS7542 RANDOM NUMBER GENERATOR
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-crypto@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml
+F:	drivers/char/hw_random/cs75xx-trng.c
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>
