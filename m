Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932076;
	b=J2OULTibzmBfRFiYHOC1/cgPrUm/5BpyBH6+RRJz8vv72ooLW7IItO4nhvOa7aRfCCKd
	 cgunxzPV2Qe/b8Tmr6GCaF/vmXoC9KmXEDpE7jIgWFAszBUMZUGAcPyaAkNcKs2HEYijZ
	 vTE/wxyanZDiOFWf8jUKOfclCFRs2c8sP3Rfu0Zi4KTtT2S2GyENkmLMPdAhsaQegNXhW
	 cLrLUZSdpvqTdMa9hEq1PsYl3aZgE8pEupSTVnpp8wxVkkPptDXNh84TCzO396twqVpFY
	 zUd1oivP7ds+jezaFLOjPNIZzTkV4eigwy7hew9/HDOp+IdhzcC7EYve//qTJ+s8bug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932076;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Date:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=Deofs/ehpgQ9V3fFmJJaWzFcl8cM55VoevOvkWyQwBA=;
	b=wSeMIsxRlk1pQJhLel61/UFGQSmlBJ1nr1tI0+WRIce8eHJa9oG3Rb7hc9D65bJZ1whV
	 t92tsLcOlUAEa8j3GRiWkAdyaNwlZ2Ed8qz7RyqQuEL+UbYWiWBRL2qU/rLD2pijrqL2e
	 Yh2J1WBO3o4OVKiWS+veppcB1afq0WvapzAYaA1ypWhySjkxdPfcdPXft4Mm9hrt3DMDc
	 5g9a2MNdN525gf3GZDUguD4TepwN3YOGuNPAGiSa2F27LfKyYv4tcCb8YtEtLjATrQI4g
	 wl91vvWhMTjmTSa2Ubc9fUkVDKERu9c4Us1uYZ2TRIfj6NTDSBUlp6pl3V/HPJwTQig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=JUhX4GkY;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2D8606A33B
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 19:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D2D8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=JUhX4GkY
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BAHnw7p2721776
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 11:47:55 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Deofs/ehpgQ9V3fFmJJaWzFcl8cM55VoevOvk
	WyQwBA=; b=JUhX4GkYG/Kn9EahxNeOourQdBXJ83JKJGNtVGskAz5JWncY1RM90
	ZoGz8Y11KEg9tVL56aIsnY/3coaRDI7856NSNbGdDBcBNe8ahsIO/DyLlp1AvPcp
	eDem2XaipKcJWxqyFG7N46X40XCOhNEo9AF7ybZ9MzP5JCiAPrqIc9OqyG04/dMm
	0sHlHmHcMfrbmO92wQRXPidVAjBWNOh5N6cQhHcnwmfmCW5YJ6BZwsmFeP6XwK4R
	U0lCylpeTMJ3znW5Wn9tlTCxF7yXudegErB2f2er7bQsTKzNHsvIl+wWm2uLqkQi
	Dyz63L1SbSrU+DFb/dTuqlwMMn9xbhHfw==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jfm25nfsm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 11:47:55 -0800 (PST)
Received: from twshared3824.54.prn1.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 19:47:54 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 39082315B85AB; Thu, 10 Dec 2026 11:47:52 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: Eric Biggers <ebiggers@kernel.org>
CC: Herbert Xu <herbert@gondor.apana.org.au>, <davem@davemloft.net>,
        <dhowells@redhat.com>, <jarkko@kernel.org>,
        <linux-crypto@vger.kernel.org>, <keyrings@vger.kernel.org>
Subject: Re: [PATCH v2 1/1] crypto: af_alg: Require Read permission for keys used by hashes
Message-ID: <20261210194311.661e55a42425@meta.com>
In-Reply-To: <20261210184259.GB1623288@google.com>
References: <20261210160103.2981813-1-jamesburton@meta.com> <20261210160103.2981813-2-jamesburton@meta.com> <sashiko-outbox-261588@kernel.org> <20261210184259.GB1623288@google.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 10 Dec 2026 11:47:52 -0800
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3OCBTYWx0ZWRfX3kVija+qVmEK
 OKurrdAido3UImE7Cyx0YCdDchUzjJoLFx5X8tRqV0ZUbw5dXb6pFSJ+I8pdWylZJ/s0I6zZ44O
 afFgA+aCEKq7ue9WdDAj6SL3jdZISUERc1NfNTbdbpJQPMWTC3BbM9wAPtq9/4FwN7jhlGZRy2S
 Wqx/PJngV+sTg0SdOW50/ffB6hJle8GtrEMOaeGtCk3rFrpwUnU/Er74LpH/VUVpGrRFNeLZAHZ
 YGBH4nf/gtsLw+6TiAU0qklH/HQMMEjMJM/uWk7gx+3TmzitsaAsOIoYc1fhLabYcOjHC8ex5hW
 3FYhIiM4eViPSXfEw5lZIoUv3rTLBcJ4Cukc98YyN6QzCH3WP98LhcB14W/wK0eDVXztzWuXHDg
 C6UUW2z5YSTadfhLcZUxzyJt/K2neejXO/YjYwrv5lEdXYroRvex1jv0foYCRR11lFWWq0hJPWH
 XJXsuwiY5v8LETPvhKw==
X-Proofpoint-ORIG-GUID: tl8yA1pLCzUbYK7ooB19Re6mUTxmgMu5
X-Authority-Analysis: v=2.4 cv=WN3qzXsR c=1 sm=1 tr=0 ts=6b1b01eb cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22 a=hZjQvwyPohazqehSUAwA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: tl8yA1pLCzUbYK7ooB19Re6mUTxmgMu5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3OCBTYWx0ZWRfX+CfMrzlMxkUk
 78t1MCZr/C0HK2vHggFHVgEiLzf4vPPBUiMluvTFAE6Su1k1UvYmH+EpBfb/HsBY3xa6gLe/Wwd
 t/gSRVQxeN7gSJ2vh6fCloJmhV49Jl8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

Thanks for the 2019 pointer; this is the same hole, found again from
the outside, with a reproducer this time.

Agreed. A logon key carries no usage restriction, so any algorithm the
caller names can use it, and the hash-socket rule in v2 was aimed at
the wrong layer. I am dropping it. The practical exposure is on the
LTS branches, where ghash is still a shash and there is no allowlist:
a Search-only user or logon key gives its 16 bytes back directly.

Unless you or Herbert would rather do it, I will prepare the
af_alg_restrict backport, 6.12.y first, then 6.6.y and 6.1.y where it
applies. I will test it in the same guests and send it to stable
citing 2f204fe718f5 ("crypto: af_alg - Add af_alg_restrict sysctl,
defaulting to 1") and 68554337b4aa ("crypto: af_alg - Stop after
finding name in allowlist").

Would you prefer a narrower stable-only change instead of the full
sysctl and allowlist? If so, I will do that.

James Burton

