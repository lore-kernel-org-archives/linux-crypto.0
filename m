Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797224769;
	b=vvES5GGFi21skSouVKWWQZfZY0qMpFHJH/mU1XIQHVuXsxhN0yxSDwnpDhvQKNnL6zwQ
	 ikfry0XT6Wuj8V4H7I/8e+Dz6QgKuqAKOiepwRqKhZaQpX6yCPAVSfatkqZLaEcKw12ux
	 +2T/N+ls47rS2az4FZI9CSkXxjroB33jsjGSGBw82VkS+07Yn4zh2lWukZ6fnKpoFw8il
	 vwjUo6GjwUfoiMCYHFqHO2j6bzTrH4sYVMyQXlRs0os43BNLmQHKGdMOXSRphGzQx04ZL
	 YhaGFz0WzRbJUMyPEyGwFA/LotD2R9BesgJntTToBRbKGUOu1r5/vHAnPWFVufgG1pQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224769;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RHOZf59RJDYk5/kJI6z8LsMEgyADOP4IDo2RvCBNPq4=;
	b=MN9RmstkI76G6SA0gXa4TfpspgkqBYmYIrxq7b6DbVQFB47kA9jnVWgGMfFmsLSu5RpL
	 zwBDSvkyDSOLXcleBz8f7GKLFKcKTnGvhkcVBf04EiSFTbImsMRHoi0AHZa36JzT2OO60
	 yzeNRpYK2glWxPPP/AxrisbPfVAOicgI/ATZnGahCiI96xU2Bv/QwTBpZgrLH7tmQM+8m
	 +s0p7YUA5h/LQdnPhfbOnEiXG/XogvRWSVEDaK4Ztgxfz3fZosYzCGBRi3/xDOosbdiIL
	 kShX5f78NZyAte/Bl1aSnm9DrP+kcfb8ak6BmFCcm3O1+KR1Ld+G2wTiNnIhphPr3ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBlx7G8+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804B860A3813;
	Mon, 14 Dec 2026 05:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBlx7G8+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797224769;
	b=hA+01Wjl27DEB2ummpK8rxgMU4I4ZrjJZClyf2ZZs5Sd6fSfdxuiq67OEfaVxaEuv+FZ
	 ZC7uR4/QqYOsyaDfqHoPr4s4iBeZJHCK6J02m8FonpFq8/uV7L78HmZrX+7oqE7ZVEdjr
	 o3mkERkTriVN8Ktip2G7bjuQVekJfCloLT6sp+GSKCGLa/R0zgFQIQSv3zz1BQjl9rx5x
	 X+0ZuDFZScF1Aqv8uZtCxxdE1rPz64C/+HkXi+9ihJZGRC974Vl1uUdz7fpuNcpXksu0c
	 FMl9+Yi501VnG3Ihw+Zzcgp2u1Im8sjHgbbsqkGOfSLqWnGRoUsic2aVKNoMHE/EzOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224769;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RHOZf59RJDYk5/kJI6z8LsMEgyADOP4IDo2RvCBNPq4=;
	b=BeXG6NUY4qHsk1n9pBTzCy7I54N9QB1gX0KK1kwYBNen9igk7UUIj9fq16dD9Sg5ar69
	 /mk1mGOql1hCXJ+qf9f2YIP3UUr3roM/qhg33CwE+2gMEeis/LwGaJsDJp6zQGG54r1ly
	 H5qcF/Ap0WyUA49WiKg26q0aGANsU+Qof0cMPu54h+TGp79SwAZDR54goe6JDOJaxp3gY
	 18sTxOaXIdnXU5ygrcheWVHspaJ/lsTAAC7HYLGyOLI/4RV3g5GAxt+Kv7n7+iTxyV/As
	 rBNLm8Lkf3t4qck5clN4+Qsuxzsi05+n5zLlebsOeMB+wFODC1ON0iDItLlKhGAJe4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 34D0D1F0156D;
	Mon, 14 Dec 2026 05:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224769;
	bh=RHOZf59RJDYk5/kJI6z8LsMEgyADOP4IDo2RvCBNPq4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eBlx7G8+VOzS9hoti01XErg6dP3Mt6Iq2dodhClkK/fxkEGXczG37iJSGAMvvdYnt
	 YCNXHKERLKXHGohD2XrymCXaVO/Rdip6pmPfRv1X/MzvreKU5Y9s7LcenaB9b6YkQJ
	 6HeWlyYfO9anLDpRsZogfv4qHCulytrBgfDS1EOQ8RUwM1m7n/xf1F0kHib2+cyyrA
	 IgMk34UpJNDSewUhgOipgLdw5PfKgx2u8vdibRU8GwShRsJa6y7SSBvU+nkhXTblRQ
	 tQrXHVLxwMO6fo3DKIDbKLkyxToCvyBovVi5+rgM42H9j33u0jt49yn/QsyOqDlQoN
	 0R2gAs4KFHedQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B0C825396F;
	Mon, 14 Dec 2026 05:06:05 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 08:06:06 +0300
Subject: [PATCH v4 3/3] MAINTAINERS: Add Cortina Systems CS7542 TRNG
 support
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-cs7542-trng-v4-3-c713bc231b9d@gmail.com>
References: <20261214-b4-cs7542-trng-v4-0-c713bc231b9d@gmail.com>
In-Reply-To: <20261214-b4-cs7542-trng-v4-0-c713bc231b9d@gmail.com>
To: Olivia Mackall <olivia@selenic.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797224764; l=855;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=EjSop3EU11ozksP7HFUUBwR7o6iSG6mV6UfR/zgMJpk=;
 b=ZrDDjEKTMQ/G9q5I85tcX0Cf/ei39ekLFKNmCDYR5rD4qIxvflAhoi+wYrH/zWtnQegwtUq4Y
 oSzsY/mMNqcAxwBi7hrj9Fs4Cv9wToosZTPhfVPEbNPupSeSrRKXl+1
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Route changes to the CS7542 random number generator driver and binding
to their subsystem mailing list and the platform maintainer.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c6..ff17c8e65cdd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6909,6 +6909,13 @@ S:	Maintained
 F:	Documentation/hwmon/corsair-psu.rst
 F:	drivers/hwmon/corsair-psu.c
 
+CORTINA SYSTEMS CS7542 RANDOM NUMBER GENERATOR
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-crypto@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml
+F:	drivers/char/hw_random/cs75xx-trng.c
+
 COUNTER SUBSYSTEM
 M:	William Breathitt Gray <wbg@kernel.org>
 L:	linux-iio@vger.kernel.org

-- 
2.53.0


