Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673589;
	b=Whq2sfu0PRx0CgO1j1nX85Pf9EbRLCujKpkVy16qBahNWAQ9cbMSJBl5KUDvv8ExhoPi
	 A7Xs0cRrQO3aGD45CaucXRayfGr/ycUOCDhkz8cFXZ0tvfEhdZ/2AcugibQrq59pqHFJ8
	 2UrDikgA+FKo6RYrA6RmZfhw6z9YU9JwoLR8w6knlY+t8+xKEdw9izje6HIU7gtlag+Vx
	 uqBfrgyrE5+lALhd9zjyB88wssXetjIm37pmSEa76t+nfMi762IGcf44SvhivQ6m+dbwF
	 68Zk4R6pDhA1wmG02fpqq3zGdW4f8iCUluGeh8VnXVVxqxYYTmBQDwXQ1wg1tONhfjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673589;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=R5Xr9LF0xklQhQ4vFxvmObo4Uw69sCGDuvuBLaFK9zw=;
	b=D6LfOwyT1UW/17+2f2Yw1uptaQuCTU5vxbEXZBbVeDNPjbVqt5rOlL932vXPT2EOmFOg
	 SMH7+xsW7pd6S9T2zAGVeBfFEhD5MPl3VyPT2o7/0ejvWnGBgX6diia7g7lRsySL5w9cq
	 XaohuECu18bAX4JNx3ARuzC/FffwiZ/GtmQP211yzDyJgJApiPLpAk+olPhoudIgcpYSH
	 48NuYljM37hKbkCU8f/EY0dcV2ilxehACbB9gc65iPEyXiINHeZ7bn4/WQYd46bxLZ8Lk
	 R7viRcsqPsq4i/ObwPzF4rikwF3s86uHCAJGjdg/QX0kMQzWnmQvxbqV4XKgP26WLYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=A1gaUCPQ;
	arc=none smtp.remote-ip=109.224.244.123
Received: from mail-244123.protonmail.ch (mail-244123.protonmail.ch [109.224.244.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D538606A31D
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 19:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D538606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=A1gaUCPQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796673586; x=1796932786;
	bh=R5Xr9LF0xklQhQ4vFxvmObo4Uw69sCGDuvuBLaFK9zw=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=A1gaUCPQ5LdmVwL0U0lSDyAw8F7gvMg5SxdA2CjOWq/oKpkEQC0I5ggTB8CDE4wrC
	 GCxa7m8quMFs9HXbarEW82xHdk1lglAUKGJ7de3bndvnULOok6MUEBLE7QB8Dj2ovA
	 TKdeRu8H5/nEpclyHRd2pvb9ZR03VuRd0mshzKyj3l1zfSNxUGpw4R6YjvV01bOxX/
	 SEY9NDm0+7RJwiHkaEnnUQipWDfx6NN6wpmej3p0m+Q59EHv9wfQwcX3H2MT2mvdRb
	 HY1QXg0I60uq3O4EcvNSCyZLH0uH890+8S5FVItNZh8N2dPJbOvTc68kVLFLodNRHH
	 z8I/XTE6z3BHg==
Date: Mon, 07 Dec 2026 19:59:40 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4] crypto: drbg - don't use the jitter RNG's output buffer after a failed read
Message-ID: <20261207195918.993511-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 93904ddb9039f3aafb0556a1d75e0210bb6d62db
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Please disregard this patch. Already fixed by commit 84e9490f10e8
("crypto: drbg - Don't use uninitialized stack data"). Sorry for the
noise.

Ryan

