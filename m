Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796164386;
	b=ncSKUut1yZU4q1taC+rlVHRAM1VSD/G86t14yVgy8q2SJxwsgWHRKF8Ox2RtkBjloPjh
	 V65IFtoZXMijnE67+hxmkLWKVKzALXhWZ3Gvdt1BffUl6f5dKmAy8HsTgb1e9EPAPigHS
	 9qem3PNc43pIRg6X39U+C37Trb/zb7KtiTnD/6DZKrMbg6fiNRv59+n5wBtK1t9+MuIn8
	 xg/d202enDvV2z5rNe/Lr3zvjJrtFmBmmOo42DIQoFnaOVPbggAp5rLI95GxwNSYyG8en
	 CBmtAtkAlvgP8nfXmC/JwzPA4nqVwpmYo9VS/bml+vY5d/+8Xp+JOx8fsFRLZewlTIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164386;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dNzk52VvT+ieD7HHNJgyt12mlMnxt57ONA25ZqvsUgs=;
	b=sDmcwjvqw3JBWL7N6yIS9tRHfi3eE7QeQnshhAYBY61v1VqC1nYwR6orsEHX212bmEEG
	 kffeUfP3ykaM3p2boGVZgXl9qDlaZJynSes7tcKNRQI/9qk6NEaAj7E80ji8rS2MixxNP
	 2TL9BUG/THJdPc+utWWPaTmpqiJ7PsAT1BUnxVaYDpLP/5KmjH6S6E+uF6YK+HfI+i+FR
	 McoHmzJaeEdJObJe3TEP1M6/8qPjMC0QzSYaI4SYpS2paQGWAXIO9YafN6mkC3shqWxCT
	 c6XDmDrChfLDGiOgH6AtJtwZAz9qAXJDysdsIk6KWeHgPYddnP3mg7Xv2bMwyFt39dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dikZnMjI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E027606A32D;
	Tue,  1 Dec 2026 22:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dikZnMjI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796164386;
	b=QRxZJpm98H+XT77GmF/hPiv/mArwxx5zT7LX8hO4BX48ZLxsJLH0KPcWtsUD1k///qvk
	 F0HhyfRCFXzJNNvhhPtI2egC7iinE7pUCsAnJJEsS+Hh3MPTVLvTYAEMGe4XDxPeILRAx
	 StcZS2FeJcJjJmn82/KokJeVrLbzPUSZrqfjtrPzuABGVUlAu8hTUEbZZA7B9ctA9QN9X
	 g7mG60E8G0V0/PrXVl+1vsLRn5TAG+hSUCGCssaDRNLTM7ju4YGWGkys9K3AoXlXxhC2c
	 bOpDkl1m/VIraFTHHDnunTfUzNrHND+tu6eBfjuHwi2ZDiTfrrpAwxegEqsSXHbetfA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796164386;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dNzk52VvT+ieD7HHNJgyt12mlMnxt57ONA25ZqvsUgs=;
	b=neU3zERcnFsM57iO5rhtXl0U5NOB2gJP+eYm15FHuENH35b5YIyB1QpZDzQjSZTnv+Uc
	 mOYi4D344CfMWZx5f3PNxVEiIfRzpK4NVScaiBEZYNuUB9m7j1wO6nl6/F3uRzQgXjWIQ
	 Obqstdb5yQmOfbb5oIJzJQAqmk+6WVOgzBrhqok3ogK4zqa6AlbBD7HdKWz8xuBlGr6SW
	 5Ckg1ul5CbS5rc6NplVTIx09Ot89e/pFbwlc2rFUjmzWn70IDnaRfr8uM/HcOv6ltMG9O
	 EBbrjz3lsTVkgKY8gQ2FAmd5R7bHqAZlxboUHkliIVTlOGjrFRZWlFb8QQJFwth5keg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 992E81F0089C;
	Tue,  1 Dec 2026 22:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796164386;
	bh=dNzk52VvT+ieD7HHNJgyt12mlMnxt57ONA25ZqvsUgs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dikZnMjIdrQjNPiSCP+A1WOr7jHu0l5bO+Ng2fYIA5b2nCUpl4V7DN7zQQ7TqgnTI
	 slGpfrlY8PJQcEG1mbUNx9wWDIrHmWK1njJb3YshRPpTBcZQXDoqqoaq8XJy3UfBtv
	 RsrIKGNnlRY2+eNdlYZMFn8Vd9ZpGXcRAUJtxIyFoHXPkdkuRaWOxTO6JYHcYrSAzw
	 VQB2j4CoTY4twcqp728sG5Q1RRvnVeQmjyeOYr3mh762t+2sM2LWFZ7DE4GGSjecsW
	 voJc6nsB9bXv1rz1dWLDHcEde2GBicCDNziJd0oYWOtDbrQFWNSF3bBfE0eypjmRdL
	 s+fThA7oKVcBg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 35A074F134;
	Tue,  1 Dec 2026 22:33:04 +0000 (UTC)
From: Alex Ousherovitch via B4 Relay <devnull+aousherovitch.rambus.com@kernel.org>
Date: Tue, 01 Dec 2026 14:32:51 -0800
Subject: [PATCH v10 5/5] MAINTAINERS: add Rambus CryptoManager Hub (CMH)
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
Message-Id: <20261201-cmh-b4-a-v10-v10-5-400aeae79195@rambus.com>
References: <20261201-cmh-b4-a-v10-v10-0-400aeae79195@rambus.com>
In-Reply-To: <20261201-cmh-b4-a-v10-v10-0-400aeae79195@rambus.com>
To: Saravanakrishnan Krishnamoorthy <skrishnamoorthy@rambus.com>, 
 Joel Wittenauer <Joel.Wittenauer@cryptography.com>, 
 Thi Nguyen <thin@rambus.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-crypto@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Alex Ousherovitch <aousherovitch@rambus.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796164382; l=1310;
 i=aousherovitch@rambus.com; s=20261026; h=from:subject:message-id;
 bh=Bd9aCgWNbaQADX7NBB116ORW6UoH7r2h1um/oYEgcMw=;
 b=DqFTuS/Vh9GAp/Ywo9hWaQ9xIhHG6fr/mS52Xn+B5FbBx4BS49I2H/zCmx2GErsv5aIjHbxA0
 m1v2TfP92cmAJyklSeu0Wf/dq3h/vW7E+rR4iLcgcEhScEADD5/Sm/Q
X-Developer-Key: i=aousherovitch@rambus.com; a=ed25519;
 pk=ECFtTdQUPAolK+qGZ6v7Xm3sRf7rnM7wxpTeFzbqpmA=
X-Endpoint-Received: by B4 Relay for aousherovitch@rambus.com/20261026 with
 auth_id=1330
X-Original-From: Alex Ousherovitch <aousherovitch@rambus.com>
Reply-To: aousherovitch@rambus.com
Content-Transfer-Encoding: 7bit

From: Alex Ousherovitch <aousherovitch@rambus.com>

Add MAINTAINERS entry for the Rambus CryptoManager Hub (CMH) hardware
crypto accelerator driver under drivers/crypto/cmh/.

Co-developed-by: Saravanakrishnan Krishnamoorthy <skrishnamoorthy@rambus.com>
Signed-off-by: Saravanakrishnan Krishnamoorthy <skrishnamoorthy@rambus.com>
Signed-off-by: Alex Ousherovitch <aousherovitch@rambus.com>
---
 MAINTAINERS | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..0dc921a090ec 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23305,6 +23305,19 @@ L:	linux-wireless@vger.kernel.org
 S:	Maintained
 F:	drivers/net/wireless/ralink/
 
+RAMBUS CRYPTOMANAGER HUB (CMH) HARDWARE CRYPTO ACCELERATOR
+M:	Alex Ousherovitch <aousherovitch@rambus.com>
+M:	Saravanakrishnan Krishnamoorthy <skrishnamoorthy@rambus.com>
+R:	Joel Wittenauer <Joel.Wittenauer@cryptography.com>
+R:	Thi Nguyen <thin@rambus.com>
+L:	linux-crypto@vger.kernel.org
+S:	Maintained
+F:	Documentation/ABI/testing/debugfs-driver-cmh
+F:	Documentation/ABI/testing/sysfs-driver-cmh
+F:	Documentation/crypto/device_drivers/cmh.rst
+F:	Documentation/devicetree/bindings/crypto/rambus,cmh-v1030.yaml
+F:	drivers/crypto/cmh/
+
 RAMDISK RAM BLOCK DEVICE DRIVER
 M:	Jens Axboe <axboe@kernel.dk>
 S:	Maintained

-- 
2.43.7


