Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192608;
	b=c2pD14mj3oXB6MYb5EtxVafkaWex2hWtplHX2Z/rpeGKKmOnppsIsI80coyzoOuLkS0W
	 czS+B7ludvzjgCxPRYjEh1yyt7GPKK8sAk8vXc8XtDP9Ksi6QyySq0Kbaj8+PGzGJaJ+U
	 V2FWbAgNfDKfD59PQKjQRhjfaNjF+ofiMfLh5AWNbnGExxCIRjQGosqklwXjs1b9sYfwn
	 RTSofdhtNGmY1gh1E+ECQ9WeaX6RVS34U6O8huAadqJqCA9pMpRHZQnQLnSfDeiMzriBh
	 JcbqV2wfcbgro4dUMiVdK0oiRVx3z5WUdvQnyIP9C7gM4znYIiXbdbG4/ReiTnmi29g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192608;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4jaA2BB2Lz9j+m+MACacHVq8UwChelqX3cWQX4b1W0c=;
	b=F+tYUd076mXbARX9/JhCk2wMUeKjv8Fhp+JteTMW7aZZ0eC8SWnE29cnfJn4+mjXa8py
	 wcgfs+N9sxIhq+sG41kWf1fVC+rQvy+HJyBYR80K9xfypUg7B+uZNMpzte6Uzs3N0EAWL
	 7VlqgWtHP/IUpGmoMZunYs3efAO9Wigjozv3j4AGIgiL/zWm57eA+4pTzjSEANkJfVxcv
	 8Dwvj5kQvlBCFibMqRrsM7iyMhXJhIC/5QkdZpL2LLL0LrzI63FegkWPQtUH6+CBBrRU4
	 eiFWrrOgjkPu0E4h87pJ+ncbBdUwWznBnmeoEohNHQriVNF7Jp8GDwCMNyQIt3Oxj1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=iu2NZRyc;
	arc=none smtp.remote-ip=109.224.244.29
Received: from mail-24429.protonmail.ch (mail-24429.protonmail.ch [109.224.244.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73829606A327
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 20:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73829606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=iu2NZRyc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797192603; x=1797451803;
	bh=4jaA2BB2Lz9j+m+MACacHVq8UwChelqX3cWQX4b1W0c=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=iu2NZRycC+kx6G1SWsESc39yECFgLG89p14u64xcZQrIswVopFOrlyZ1MxscCDj9A
	 GFgSvQTVAetBJn25IsgC172tWlnhFV5RPQcNkOUiG1IttW5a1zuTTN5vx86ei9C5ZT
	 whR376OWiCqS4tHfbyyQ/ji5ve1ZgAQ78QuPHtWbtMun30oDbw1ZK4iThkZIl4M5go
	 i0LJFjOevX9isfuzT8HyY7gVFxzdHJvEGD67YJxsRbAq9NuRkHtOQLnqnIEsasydOl
	 4ZW/HzRxwAi/pcq+2TqsbsBQScjymr8y2iOlar/baZv9dro+qc/iCncaUfsw0Af9ut
	 Q+LqXoxdxELfQ==
Date: Sun, 13 Dec 2026 20:10:01 +0000
To: "linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>
From: CLS Labs <cls-labs@protonmail.com>
Cc: "dm-devel@lists.linux.dev" <dm-devel@lists.linux.dev>, "cryptsetup@lists.linux.dev" <cryptsetup@lists.linux.dev>
Subject: [RFC] crypto: Reintroducing Threefish for storage encryption
Message-ID: <4l2rO7Bg9XjRgiCma-OgfcDB0itYkJF1TW_sr2ccypds-HydcmHnLQU7ys-EhDRGlcV70gtCVRQQosOgDX4xiwil76h1OnonKMYwP4b_-uQ=@protonmail.com>
Feedback-ID: 240981044:user:proton
X-Pm-Message-ID: e59a50ae7c3908595a3d0233c4767906b9111b13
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

Hello everyone,

I would like to propose reconsidering the inclusion of Threefish in the Lin=
ux kernel Crypto API, with dm-crypt and LUKS2 storage encryption as potenti=
al use cases.

My understanding is that Threefish was removed from the staging tree in 201=
8 due to a lack of adoption.

Considering ongoing advances in quantum computing and the potential future =
applications of AI to cryptanalysis, I believe it may be worth revisiting T=
hreefish as an additional option for cryptographic diversity and long-term =
data protection.

In particular, Threefish-1024 offers a 1024-bit key, a 1024-bit block size,=
 80 rounds, and a native 128-bit tweak. While these parameters alone do not=
 guarantee superior security, they make it an interesting candidate for fur=
ther evaluation.

The intention is not to replace existing algorithms or change encryption de=
faults, but to explore an optional alternative using an appropriately revie=
wed storage encryption construction.

I would greatly appreciate your thoughts on the feasibility of this proposa=
l.

References:
https://www.schneier.com/academic/skein/threefish/
https://lkml.indiana.edu/hypermail/linux/kernel/1807.0/00809.html

Thank you very much for your time and contributions.

Kind regards,
CLS Labs
