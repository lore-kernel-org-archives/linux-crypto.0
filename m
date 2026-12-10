Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918480;
	b=keU7fREwkMm7pYQ1xHowBYav+ZdmNrH3Qg3l0NDZMKELuu1ExaXQmYHF948LNWJHyP4n
	 mzqgDUMAqnBTBEVcxqyk/MIP9Kpx0hBfHp9SbPA6sEBuOWSvPKs2pNiacnx2iJ4wTqp42
	 A7QbMW0v46vw0Od4ZSkyx0DRQSFP0wH8ke5pHPpBBPujYmLWuPePIcbiSNRpSJ0nFrieB
	 /b24a/z50aJVQI+wseCD8phHitzp8F7fEf+2A20Ki8fH6EtBjjvSSfiPoK+7Brbv9eQ0Q
	 S51cplM8c0WlSDqlLYgs6m5Lo69lk2A2kCV9TG884dPzn7Wqz4CLhYnEF3aarfi4TRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918480;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=CGVC2higGiW4X29sEjiGZD44kKvYP5cJ9WdBGGgKyNU=;
	b=uODmkzW341SNdN1daBuE50ru+YkfOniIOtEveqkFesS5L1C7dti3VGDPWrcq+ZQyDszd
	 nsD3NqyzEtYT4NdZffPbATMJm8zHb7hlzPBdyj0TLVJijDKcI3+penadPwBP5znRef8D1
	 SWrpvd8G4/mknOZmRt3fIFDdx1kccm+Mhqhb8tnLQdjQNfoiD8K8RaaWZdR/tIr6sxJc3
	 QFWkpAj4Pa5aNYRl1sYnRKdrRJyBNO98eNj28PvWeq0rM3QaD/CQOxZFyDyGwpy1Gb8sU
	 k/4sYUcG2jJmp6Pcq/HIdWRjHkREbzu3y1X4tq1iBi65iaTck4jsXaTdQefwYjrMPNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CTe4vfTZ;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9568E606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 16:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9568E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CTe4vfTZ
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BA470Pv1029019
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 08:01:18 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=CGVC2higG
	iW4X29sEjiGZD44kKvYP5cJ9WdBGGgKyNU=; b=CTe4vfTZY4/nMrX8MIbpxmBcs
	r7/w+LTtALPYWcaXCh3AOo3K/8ZsPBbQyXsdjwc/2ooj2gGVmR/ARWMp+n4WQ8UX
	9XDRydwvDfo4qrg2WHzsPUVwHwCF11l64Ii6A02z9kt2y0tjctKqZl2Ou4fP7Ckw
	R+K+T2aSGfcxvZl7JlSkb0JAUNoHvEsdwBhFsO/Fvb78AuKa5hnl+W5FeKFmugGR
	p8FenzjlCbbjJAyyxbLw7BBV3bFjauOstZWJtgqtxu+9sZ+/2GEoyrc7wEB4Fq0Q
	7knuu8WHvOMrdX8aW+UuUZCP+pNDzHLKUnYvBLAI1TJNpKWhRwAvLEwwbr9+A==
Received: from mail.thefacebook.com ([163.114.134.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jfm25kh2n-4
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 08:01:17 -0800 (PST)
Received: from twshared43513.53.prn1.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 16:01:05 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 468A3314EF387; Thu, 10 Dec 2026 08:01:05 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: Herbert Xu <herbert@gondor.apana.org.au>, <davem@davemloft.net>
CC: <dhowells@redhat.com>, <jarkko@kernel.org>, <linux-crypto@vger.kernel.org>,
        <keyrings@vger.kernel.org>
Subject: [PATCH v2 0/1] crypto: af_alg: Require Read permission for keys used by hashes
Date: Thu, 10 Dec 2026 08:01:02 -0800
Message-ID: <20261210160103.2981813-1-jamesburton@meta.com>
X-Mailer: git-send-email 2.53.1
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX+MP1tFidvfnx
 zCrjbwPbD6v7qA6+tGB4oDSjdhAiJHv1ZBbblK9XtfGzZUfrNKyOO2KN06D7vPIunrOgHE5hQlc
 jQK4JNz7p5MMNWfgfHf1HYB1R6H64XTN3r/1fXB8IESHHj6U8weL2Jn3tbNPLqbrLytQIdYoNQP
 8RGu1Sn0sTPU2rbCyD15AogZJDk02I2w0RYeHkUFpmogsU62t3K+LCs0Zk9c5eLoSquyqM6Od5a
 UYRnKrX/hRjz1H7SewKD5NaI4ImaoMaeL19w9brZQrkVyKlLByvCUzqty7/vEGyD4b4x2QzMNkT
 hLUDZGqZsno+oWz8V5XBK9CTSktDx/D6CM4G4PzSQfaHK6t03NNSVZzEMaEsgvmz0OAwKZCMoNp
 9NKtSZuNFcHJ52xmA72SUzcech+sOQbJtCQtPvYJqVQ94n5Y3x4DhChomNp6NlnG6RtKvkbZEM1
 iW6cwONKboDxy6rTK3g==
X-Proofpoint-ORIG-GUID: -VTNUn0ln8GUBabRs9MvH8amJ4gr5J8h
X-Authority-Analysis: v=2.4 cv=WN3qzXsR c=1 sm=1 tr=0 ts=6b1accce cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=_78whYxrdx1mplLwxq1U:22 a=VabnemYjAAAA:8 a=J3pQfQ4N829BL6iw6hcA:9
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: -VTNUn0ln8GUBabRs9MvH8amJ4gr5J8h
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MyBTYWx0ZWRfX9ok/tk26AhGh
 gyb0GTliuS2hhJNbW3JcfxhYdGJg1uvohLlKdEY5xzBhpZLu0YXSi1IrqeIprjkJrcco7fHwXPg
 vY70Hngc8elDSwZO8pCN94JQWNwejs4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

One fix in crypto/af_alg.c, found by code review against the current
tree and confirmed in QEMU guests on current mainline and on a 6.12
stable kernel (reproducer sent to the maintainers separately, not to the
lists). The keyrings maintainers are in copy because the permission
model is theirs. The patch follows as a reply.

AF_ALG KEY SERIAL HASH PATH USES SEARCH INSTEAD OF READ
Current mainline: b83b037f934ea2bca81cc159e11e6814bb435ac7,
present since 7984ceb134bf. At the default restriction level, an unprivil=
eged
user used hmac(sha512) with an unreadable logon key and another user's
search-only key. The output matched user-space HMAC under the known keys.=
 This
is a chosen-message oracle, not key disclosure.
Stable: A Debian 13 test of 6.12.118, which has ghash and no AF_ALG allow=
list,
returned each 16-byte key directly. The Search lookup and payload copy ar=
e
unchanged at the mainline commit.
Reproducer: available, sent separately to maintainers.
Conditions: The caller needs no capability. CONFIG_KEYS and
CONFIG_CRYPTO_USER_API_HASH must be enabled. Current mainline also requir=
es a
registered keyed hash permitted by crypto.af_alg_restrict; hmac(sha512) i=
s
unprivileged at default level 1. The path accepts user, logon, encrypted =
and
trusted keys; the direct stable trigger uses user or logon with Search bu=
t no
Read permission.
Suspected location: crypto/af_alg.c:lookup_key() and
alg_setkey_by_key_serial().
Proposed fix: require Read and accept only user keys for hash sockets, wh=
ile
retaining Search-based key use for skcipher and AEAD.
Mitigation: Do not use the by-serial option with ghash or other keyed has=
hes
until patched. KEYCTL_READ behavior is unaffected.

Changes since v1:
- Restore -ENOPROTOOPT for unsupported key types on every socket type.
- Update Documentation/crypto/userspace-if.rst with the hash-socket Read =
and
  user-only rule while retaining the skcipher, AEAD, and RNG Search rule.

The v1 submission had message id
<20261210013316.3475918-1-jamesburton@meta.com>.

James Burton (1):
  crypto: af_alg: Require Read permission for keys used by hashes

 Documentation/crypto/userspace-if.rst |  6 +++---
 crypto/af_alg.c                       | 15 ++++++++++++---
 2 files changed, 15 insertions(+), 6 deletions(-)


base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
--=20
2.53.1-Meta


