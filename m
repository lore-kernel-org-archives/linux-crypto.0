Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.77.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201965;
	b=e0q4ofOb1PieTMrKVUlawPOLzu30f3JUDHysp31ReJuD8wfnofSJbfTZWlYQfARcE3/+
	 9gfOgtAkCdCquXLUWW6C0pqPZpwcy6isk0sbo+HNTs9hObuhgk/CesRL50evHK0Ud3ZLZ
	 ekOLitguS6oGMx/usQD2TMxyZEp3M6qBZEMsGoPV46Baxb0n6IPi6kpKM4iZDvxxk15xA
	 2UyhiAVfl3FjYn8r+6TIoWrWq945y5dqn+GwwudM2loZig9uboajW5dGY7ytAthE0/RPI
	 Fkmefh1DtU7KHlb3jcokQTvCg0xGgt87pfhjW8wmKQtSRIRl/GYFK32q0k5Rv9+L5TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201965;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-Id:References:In-Reply-To:Mime-Version:X-Mailer:
	 Content-Type:Content-Transfer-Encoding;
	bh=44AVK5uaj2Lagxtz/vG8xA7EKV/05mmaEJ1KJCI8llY=;
	b=vEcStj7qr+GsO+4sg2rnWRR/ATWnjQCyxhWN1oxiwLpYH61V4OtGm5L2ggQ/4qTgB2gt
	 DDbIerMhfhXP04ECHV+hpThUEMekCHo1crsg9nXFKCOWN5qbVMK9pxaYSTs196RciVnD1
	 P14Uz1JG5nl0vUT2ZbsSgw8SwZDxZZwQFiOrQWO9+U/KHmZSJb0/RnPaS/GK9kbV2QzkT
	 8RyOBhggnw5O8HoSUE5qlyfBtSo39N8fL3GwXq6pFFny/mIw4gmXaAqD2ic3U7jipZMCh
	 aB6yZTCHab6VvY0b6rFFxGgitOiMIyWxYrbM4HXbtesyu+jJPX1XGWsIP7AEZ79vwIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=d0BuBwuU;
	arc=none smtp.remote-ip=77.75.77.23
Received: from mxc.seznam.cz (mxc.seznam.cz [77.75.77.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F2B606A31A;
	Fri, 25 Dec 2026 12:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F2B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=d0BuBwuU
Received: from email.seznam.cz
	by smtpc-mxc-6cd498db94-s8jmp
	(smtpc-mxc-6cd498db94-s8jmp [2a02:598:96:8a00::1200:597])
	id 4e51b29ab0a500304edf3c82;
	Fri, 25 Dec 2026 13:31:47 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798201907; bh=44AVK5uaj2Lagxtz/vG8xA7EKV/05mmaEJ1KJCI8llY=;
	h=From:To:Cc:Subject:Date:Message-Id:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=d0BuBwuUkifUYse3nx0wNaQEeRVA/LwLcXZ/+QCGsjZuDN3Mdt5ln4egpVl1KK5CV
	 3PdGo5TuYtdwC4DG+EhJ3zZylDf3sS+dh/WGU0Hjegfl8z/7dm+cqp796v7DkfAMvE
	 K9NzKEmSsAaEK8W1zNvnortLTZfak37K1w3uID1jeRh6gFLOgg57OpHfI74dSnjNrC
	 j9OAzaFa+kapQUXaU78ilT4b1H1LnRQ4huYMdT79Itd5uqI7pP0PDsNofWGGO+8h9C
	 YYPpbMNpOCjCwFYGlihmvtU93QcwIfNuBYLJIjWoM8FZk7N4hP2AmL1+j7EZWnbVWT
	 l4BpYWS41MFJQ==
Received: from 184-143.ktuo.cz (184-143.ktuo.cz [82.144.143.184])
	by email.seznam.cz (szn-email-ebox-5.1.48) with HTTP;
	Fri, 25 Dec 2026 13:31:31 +0100 (CET)
From: "Tomas Paukrt" <tomaspaukrt@email.cz>
To: "Eric Biggers" <ebiggers@kernel.org>
Cc: "Herbert Xu" <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Frank Li" <Frank.Li@nxp.com>,
	"Sascha Hauer" <s.hauer@pengutronix.de>,
	"Pengutronix Kernel Team" <kernel@pengutronix.de>,
	"Fabio Estevam" <festevam@gmail.com>,
	"Radu Solea" <radu.solea@nxp.com>,
	"Franck LENORMAND" <franck.lenormand@nxp.com>,
	"Leonard Crestez" <cdleonard@gmail.com>,
	"Marek Vasut" <marex@denx.de>,
	<linux-crypto@vger.kernel.org>,
	<imx@lists.linux.dev>,
	<linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: =?utf-8?q?Re=3A_=5BPATCH_v2_6/7=5D_crypto=3A_mxs-dcp_-_Keep_the_s?=
	=?utf-8?q?tate_of_a_hash_in_the_request?=
Date: Fri, 25 Dec 2026 13:31:30 +0100 (CET)
Message-Id: <}j.Zswl.10M0COO36{J.1hBc8Y@seznam.cz>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
	<20261220190011.313877-7-tomaspaukrt@email.cz>
	<20261220194742.GA6798@quark>
	<1L5.Zr0R.1Vp80ygTzAJ.1hABmf@seznam.cz>
	<20261222211847.GC1103432@google.com>
In-Reply-To: <20261222211847.GC1103432@google.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (szn-mime-2.2.28)
X-Mailer: szn-email-ebox-5.1.48
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Eric,

You are right, and I was wrong about digest(). I had only tested it from=

one thread. When a thread and a timer in softirq context both call
digest() on the same tfm, about 1 % of the digests on my i.MX6ULL board
are wrong, and all of the calls return 0. The mutex in atomic context
and the broken export() / import() are real as well.

So the first patch of v3 will remove the current hashes, with Cc stable.=


I would still like to add them back with a new implementation, as the
last patch of the series, so it can be left out if it is not wanted. It
keeps the state of a hash in the request, has no mutex, and
export() / import() work. The same test gives no wrong digests with it.

It can also speed up IPsec, although it is not used there by default.
With AES and HMAC in hardware, my board receives about 70 Mbit/s. With
only AES in hardware it is 53, and with everything in software 47. When
sending, the gain is smaller.

Tomas
