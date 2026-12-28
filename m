Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455845;
	b=4QqAstFHRPCC+W1GANXk1YjmZ15mPv6qIf6knFNqHbtnmxQD2/UrtuLXYDz2INmoWsSH
	 Aix1a0eLkB2+J+QRXWq5T1ndtchcQ1VODGPvP1eENdQmOI2gJOvRJCQw2sjV+aAa6zOJ0
	 GMOYPbch2LFfX8kfmU22bw11E3kSoUC7H437qAKSlUQx1tjamR7Owc7othUW+LFeWAz5w
	 dJtQcxe0+iTu3pSR+TkJM+/vTSwE38UVL1f0Y7V8iYtxcEzMWSqtuCRgBa1UPmVefBFU1
	 FD0vos+xN+PvDqjbdyN5WhRRHGoZOH6ZG/+qQqSNZLlMPkaJK7x20fyZOY1YxPhJhrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455845;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ytr5w8xpiVEw7RvbzkqdVAItg/qZhb5bmIFoUqYxw+U=;
	b=BJMIFlJRU1YzSPMOgv04W64fSIMQMioqbvFjaI852vjISKBHcazwRPw0aX8c32ssNstB
	 yRgKM4SgiT2NnNZkfdI9HjOH+PGuK8hv6TpALd+kmYC7E7GjiLo53P+ZEWCZb9OUn7mUn
	 znfXthoF7Ie8WPr7TwodXLOYvut2EGMt4RqutMYNfzRwXtxCLot+uhBNzLSxMpf2glkrV
	 F/m4E9xVKTZ60s3U+eJkhhGbYTZ9BN/VPomFo5cZWRuHd1N/KP/HlIFlaXT2edPP+N6n+
	 /uncgh7OXWCyU4qJ7Qoe3ic8ebixZFIuaIxOTW/vvfB9+TmKKeDY+CeD+ReVm0ddAAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3QmKZNB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235A7606A31F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 11:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3QmKZNB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19C771F000D9;
	Mon, 28 Dec 2026 11:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455844;
	bh=ytr5w8xpiVEw7RvbzkqdVAItg/qZhb5bmIFoUqYxw+U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a3QmKZNBOqP7SYAbiS7krgH545W5yCReO6GIHSTvSBIp855Q41QWIMyWTr1PL6kbV
	 6pRxd+ODsC54r58yR673QkU2+I4DnqlbHoBCs17d6IjpSVpRD7Nse4sslX3RaaIgVX
	 H+IjgbvjzWGWUmzw9Tkn/Zb2+vqcMLqub+PNFSaZDmihPmvI4N6oxCCQuCOHikpLBO
	 PuceKRtynydqmUWKTuyhg/MxOVtBLYDi3BTbL0N2Tb8Ueqz5/qIIjnrryp+rpqoRqy
	 qkE9aajn1ZZc2v88uWWSvvsPvGFP7c4+dnSNpUZcTjC/yvSmTG0yJ4xm4ufMrBDN6E
	 pOXhnkWnddRBg==
Message-ID: <sashiko-outbox-290261@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/25] crypto: sa2ul - remove unused SC ID range
 tracking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manorit Chawdhry" <m-chawdhry@ti.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, Keerthy <j-keerthy@ti.com>, "Colin Ian
 King" <colin.i.king@gmail.com>
Cc: "Andrew Davis" <afd@ti.com>, "Pratham T" <t-pratham@ti.com>, "Kamlesh
 Gurudasani" <kamlesh@ti.com>, "Udit Kumar" <u-kumar1@ti.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261228-b4-upstream-sa2ul-cleanup-v3-9-851e10a43d67@ti.com>
References: <20261228-b4-upstream-sa2ul-cleanup-v3-0-851e10a43d67@ti.com>
 <20261228-b4-upstream-sa2ul-cleanup-v3-9-851e10a43d67@ti.com>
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
Date: Mon, 28 Dec 2026 11:04:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: sa2ul: commit message names non-existent struct
  sa_dev_data
--

commit 91e12654aa7320c9eab9c319dd86a833a40ab3d4
Author: Manorit Chawdhry <m-chawdhry@ti.com>

crypto: sa2ul - remove unused SC ID range tracking

This commit removes the unused sc_id_start and sc_id_end fields from
struct sa_crypto_data and simplifies the security context ID calculations
in drivers/crypto/sa2ul.c.

> Remove unused sc_id_start and sc_id_end fields from sa_dev_data.

[Severity: Low]
Should this say struct sa_crypto_data instead of sa_dev_data?  There is
no sa_dev_data struct in the driver, and the fields are removed from
struct sa_crypto_data in drivers/crypto/sa2ul.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-upstrea=
m-sa2ul-cleanup-v3-0-851e10a43d67@ti.com?part=3D9
