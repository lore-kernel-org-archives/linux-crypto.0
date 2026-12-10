Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921077;
	b=ErJ1hzRYw6ONREW+cI0srI8zWG8JPE8clZ/02xRENq4q3F0RcWG+H18Rs0aVwuVFN/Ho
	 jzDIr6Vu/fjpZPBwFj7tEKUb6bOJVIv5CmNVR1n9KPifC1PvCndIkPMNB1Wl9xiHsLWSz
	 YLRKblNZ84s0CHSioSOVvl8eILdAvI/vtS6qtVcJZlT49YzxjMC5AMb7tLdSdOY5Cxgan
	 eomQpOIwgMKMB8iXlzTNbHgXBwgNJmeRbxPkqwCTHN2tJHk0D4+Cdl/mxzp/6YPKPvdKV
	 0mwv9CZNyEOtqo60QMApLwYjuDSYlwEpCzjYv32l9HLG3RnTW1S3OUfwKnfqcvfj25A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921077;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Message-ID:Date:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=pCcUISbE9ScnS+HeyjSA3H0uDjl8BpRWWIWrAJTciEw=;
	b=C3Ezmq8SMuWznQpVvqaaobbKyQ7j2sdatt8r0rUgXmuXtROBxJq9P/nOWxd+I/LA/d/t
	 1PeHYg1rCgUz8E3XeUj66pmzfD97H1ZXqe/dlwhVWzEOYUkhD6qLNQi/vfXcW87MjzBzG
	 IVJ9QsbRpVn4XD1RRIzBaNqV/biTqNPCdZD1tLMNHvbc5cWRr3sKGnq7EwsLuSQsMfgqa
	 ERfTlV/7Ooi44M469z6e8ubBhtrc+z15rTdDjWNrN6BXLGCJ6KteWpeKogQamp8H40Gsj
	 edMHf7TmmEa5CpG4aMLpHaDUbX0ntWa3UzVYoipxcESuzhp/78i/wrK8eNDcjp4eARw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="Wq/BqPq1";
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69943606A31A
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 16:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69943606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Wq/BqPq1
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA46oSO274521
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 08:44:36 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=pCcUISbE9ScnS+HeyjSA3H0uDjl8BpRWWIWrA
	JTciEw=; b=Wq/BqPq10Tw8hSrAOcjOgc/koM5uddMDfAVcPKCq37NSOVTSOHgkN
	5iIHd+kH1tdnGKGOFZ5AJxyNflyJG68GaMLL2FMWv/vdebS5wisCRJRordtbCcaV
	7WYzU6h7W5n6kvJIk2JWSimxNQ/Qjti6Ez4hdisTVnMW0VSyoBWEB/HAKvPM/o3l
	kxkNJskPyawcr80YUh3llyQcDMABpwHorwxGkj7GWznLdVOyUs6Hdo0QME+XLckD
	LsTAxdi7bXE4SwARTA7kAFP4Zqxl+fRn8zqbEc4xkfuM7MTNiASESOtRHG9Ftj13
	s1kQiugbG6rJ+TXT+zPrZ7q0wJtzq51LQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfjs8v908-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 08:44:36 -0800 (PST)
Received: from twshared109544.02.prn6.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 16:44:35 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id EB2A9315117A0; Thu, 10 Dec 2026 08:44:33 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: Herbert Xu <herbert@gondor.apana.org.au>, <davem@davemloft.net>
CC: <dhowells@redhat.com>, <jarkko@kernel.org>, <linux-crypto@vger.kernel.org>,
        <keyrings@vger.kernel.org>, <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 1/1] crypto: af_alg: Require Read permission for keys used by hashes
In-Reply-To: <sashiko-outbox-261588@kernel.org>
References: <20261210160103.2981813-1-jamesburton@meta.com> <20261210160103.2981813-2-jamesburton@meta.com> <sashiko-outbox-261588@kernel.org>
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
Message-ID: <20261210164433.EB2A9315117A0@devvm45918.cco0.facebook.com>
Date: Thu, 10 Dec 2026 08:44:33 -0800
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfX3yofC7snvJgD
 VtAEdUz3GADUANq9/ym2hu44a+V9YG3m8NAWrWYuUI2gjhVZCIgQekFaOoV5BIYk8z9qRh03y4h
 06j8NEmIqPTwMbt8XJt50wSnpsCPEx8=
X-Proofpoint-ORIG-GUID: 1hsbqY2qeUwezro5kQWwVDwac-7hOgXo
X-Proofpoint-GUID: 1hsbqY2qeUwezro5kQWwVDwac-7hOgXo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NiBTYWx0ZWRfX9/fh+6vg4URf
 gAuHJyIj2dzbI/T65pPu5KX0+1aqcd3xoJtWFOXX8butEqiAyRoNvCErWfoR0+0eut7fYfZzmR6
 6n3V0dHirFd3RcAUTyEynvcLmMzoPNTcpV9Uxjy3D+3uYXjuYF4AbzHOEbwhKDkkxueCjez4cEk
 ysgmaljKXmiZgJGHAK6DJGEgfS9TV3jRAkNOtoR1T2nkIPnqG7yibE/ERTTMT9O/4w2M/4FYTBd
 Qu37EZylNp4ed4Dk3GROMQx/meV72HpY4vRvga/wyEXej2O5df33Xg4/XeNGU2WbClsPTsu3eqC
 W1HBhitLqOC36maOuYLNKOurhQZej+5ACGm2FvqltB3469Wu7ba+X8RW9oIknsmMvsoa6YynJfg
 araRaXO/6z326MVOoKdYSbvtSZxB6zRUkId+23aWw1dUl83nFqIdgX/6fD5bTw1kZ76zHAZaWLL
 TIlVIU+lNDS1DEpVS1A==
X-Authority-Analysis: v=2.4 cv=K+a3jCWI c=1 sm=1 tr=0 ts=6b1ad6f4 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22 a=3iHJLWdmX5OzD6bzay8A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

Agreed. Requiring Read and user keys on every hash socket breaks the
documented use of ALG_SET_KEY_BY_KEY_SERIAL for MACs with logon,
encrypted and trusted keys. A logon key is meant to be usable without
being readable, so hmac() with an unreadable key is intended
behaviour, not a leak. I withdraw the v2 hash-socket rule.

What remains is narrower: keying an invertible keyed hash from a key
the caller cannot read returns the key. On 6.12 stable that is ghash
(and polyval); I first saw it on a Debian 13 kernel. On current
mainline those are gone, and the seed-keyed checksums (crc32, crc32c,
xxhash64, all CRYPTO_ALG_OPTIONAL_KEY) are already outside the default
hash allowlist, leaving only af_alg_restrict=3D0 and AEAD templates that
wrap such a hash through crypto_grab_ahash(), as the review notes.

Proposed v3, for comment:

- keep KEY_NEED_SEARCH and all four key types for every socket type;
- in alg_setkey_by_key_serial(), for a hash socket whose caller does
  not also hold Read on the key, refuse algorithms whose output can
  reveal the key: anything with CRYPTO_ALG_OPTIONAL_KEY set, plus
  ghash/polyval by name (they carry no distinguishing flag);
- leave callers who hold Read untouched; they can read the key anyway;
- handle the AEAD wrapper case the same way on the aead socket, or
  leave it for a follow-up if you want this patch kept to the hash
  path.

If you prefer the check at the algorithm level (a flag for universal
hashes, or a hash_allowlist entry in stable), I will do that instead.
The stable backport is the case that matters.

James Burton

