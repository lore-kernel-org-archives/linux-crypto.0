Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151982;
	b=37v3v/zx7o5oxXW8+ShcS44BqhRv33d+LZWBhXIIvkOSDGrPMQCAWi/BSnv28b8pAq7u
	 qRiGvY7QdMfGTwiM8fml4rt1+QngiSos2vJsFuVarHAnCjv8+on7GPNsOHteZMuHPHn+n
	 +y6Ip/VZPMhWfafUd67CqN/O+u5Yb2+aMXVRTWAhooUnL+8ZOPH2DQXNuyf0YADyx74UU
	 NUgtfGRkXK97CjAMcTTHTmgAOFUWozPb6YzJ7Z6qqs8RFLQRmgU//pOzrp87kmDU89m/o
	 vZikYSKjBW84LkgiI4D1fP7/ouGdL3WExfr15wQ3omIQAXZl1/oc87oIyE2svjZeY5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151982;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=txupUVJT7XiKDPaKcHAfk4eOTNkF084AIyYKuy4C9/E=;
	b=GIod9jvjXgcz8tk6IvCkJzKCNSY6/N22sPz6yN25VQMEe3EoPJLLSqiSlpLnpA0cXWL9
	 fuEgaEQeXcgqJVsJPaWbx/V1ZYb0cBiPIRfBQG+5WpPe5opbnVhvuMn3bwAsolVw17hVq
	 XNN4l0wAEP7C1iCUg6olLAieq5FETnr918v9Mi8OW41x9dO6lEZAM3yVEQYf7gbZ9o9yK
	 kEXucoVzGBsognupP8lJhbRwkMGjQni+MFdFZ1Lmj7qR4wPULAswrPVFxfVWBLThy98Hj
	 Nalg1Vr4nOs5JCt7oYxa+0e4HDYMIVPKsLtm22JJOqToVJqrTKTYrm2g0szm5+iCDDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIPtgHun;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1EC606A32D
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 08:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIPtgHun
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FA2A1F00936;
	Sun, 13 Dec 2026 08:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151981;
	bh=txupUVJT7XiKDPaKcHAfk4eOTNkF084AIyYKuy4C9/E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XIPtgHunIpPkgNCjOQpYKxjJ8DMekDnbBsRTkJWlY53+FNIzdkY5BtuwyZpP0AJp1
	 fY3AoWjAXjIxTQgf7h1yP+xUjg/uZFBUgW7ZY89NLV7Cz7xeZK2st8YV6c5jlpDtyf
	 GqlqfuMJtZHqh+9VvIFH6+RTJ3kBMMoaAB9dOh/aJIdelpfXrro/tN06vqHMERZ4hq
	 ryanNLRq3bfkOb9hHK1Wdl4iviWd0PeCrYxLzBk4rOuAlqBzsWv9mWJeP/+v3Oa4dK
	 GajE+dd0BoU4zaYrpTq9UYsPGLPZvTKE5k0xQjSHpPyTtTi6b1MRnAbsA+tIZ8sez1
	 JlhvOUjlZZaxw==
Message-ID: <sashiko-outbox-266489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: bcm - Drop the session count on AEAD init
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wanhui Fu" <fuwh1120@163.com>, herbert@gondor.apana.org.au, davem@davemloft.net, blum@kernel.org, kees+treewide@kernel.org
Cc: linux-crypto@vger.kernel.org
In-Reply-To: <20261213084807.1056927-1-fuwh1120@163.com>
References: <20261213084807.1056927-1-fuwh1120@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 08:53:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: bcm: missing Fixes trailer for aead_cra_init()
  session_count leak
--

commit 17fb7c59404bc8bf86af82835d587d34c1ca4daf
Author: Wanhui Fu <fuwh1120@163.com>

> crypto: bcm - Drop the session count on AEAD init failure
>
> In aead_cra_init(), generic_cra_init() increments the active
> session count. If crypto_alloc_aead() fails, the session count
> should be decremented.
>
> Move generic_cra_exit() next to generic_cra_init() and call it on
> the allocation error path to balance the count.
>
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

[Severity: Low]
This fixes a session_count leak on the aead_cra_init() error path that
has been present since the driver was added.  Should this include:

  Fixes: 9d12ba86f818 ("crypto: brcm - Add Broadcom SPU driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213084807.1056=
927-1-fuwh1120@163.com?part=3D1
