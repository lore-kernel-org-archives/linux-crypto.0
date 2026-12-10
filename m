Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866406;
	b=r9/I2hchLnrJY5TQqOS35NXFNqQjHR3Z0/OxPu7Fou/Xjduwj6HEuYNbcPB5ray4RMKS
	 LbPB9kKY80D+rSX9sJMywYKzplBRCDWVp0sNAbswyVlPNwbFCv6QPk63JcZ4w9CMNrmLG
	 9RGyPbPU621Z7GKBJ4ffbUGFAthl2BPVxJP0PpWzG5usYayFgJNextBdlpdYgyG3JDqae
	 FMhR6DY2sbc9QuBrH8lc47joA9u38Oj29lDM7YOJVicODeVZko0LUCJMtODOScbao6nT+
	 gYaQAsFRkSYCqr+wkDKgDKPPNgaspr2Coy5FXViSppqOxQto/eQUNOGBY6TXqNvXgdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866406;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=QE/Oy5ljhPasi/TC55tIHCPsj5TSeaq2eXPxHqT4O7I=;
	b=12vDMvwEka+kNcWqPG2E2qhyjNLV4kqt8+I3u60iDIAuW9lba3HOrbG1iUYZXbJW+njg
	 PLNl7XM45wfujQlz1q7dmNYSkaYHO0rw4nCcYAXaVzAGCf7a6icTeGw0R484xhFCo+NVU
	 qNooxB70oM7ZhgKn1uWU6WxmZPIMzfTBQuKTbMqBBALhJzOkgTeSR0UPXAGLI19ABO0B2
	 iODBl4utBXNbWWcshKX4sCscSOvdz+YgCMUuTHMePA3RQgpG/prz2iXTQq+ZRP1yLasZV
	 ogyndIZtP6slnKmRY//oo/Ru7jBZvFRvjkXXQBm4GWTPl8Uh0NHuQp/syarNXG0BDEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=OL73avaa;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614DC606A31A
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 01:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=OL73avaa
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B9NK9rk1111338
	for <linux-crypto@vger.kernel.org>; Wed, 9 Dec 2026 17:33:25 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=QE/Oy5ljh
	Pasi/TC55tIHCPsj5TSeaq2eXPxHqT4O7I=; b=OL73avaaraDmttnQojCb0eHl4
	TVk1sEksJbIpvpxj1LoVuPHlObADHiCGhbOQWu+ixTpCuWUVm4rjKax6auAfckK3
	ICVSdh+IbVmwXdSihX6fdO28LnW5AvGZ2dTB/JPnWg8NMFS3GebQMHqJV+ognmz1
	nApl/ggyt5gKU1XXnFOEnCozCPnOHeFFRzMhFKCSIP6rzlCbD5CUATxJDZK5unQh
	Ek3Bvlf/J7RmG1HNopjZWlnd9dNFUuHUFCBep7SmXGf2vyLsuINQfaBis1mluug7
	LMz5p9WSeQW3N0iQjP2BJpyALwN8jX3WklEssxz7hJJlnim6muZPQgcL1V+lA==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jfgjerr44-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 17:33:25 -0800 (PST)
Received: from twshared51487.51.prn1.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 01:33:24 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 45E773122B61A; Wed,  9 Dec 2026 17:33:18 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: Herbert Xu <herbert@gondor.apana.org.au>, <davem@davemloft.net>
CC: <dhowells@redhat.com>, <jarkko@kernel.org>, <linux-crypto@vger.kernel.org>,
        <keyrings@vger.kernel.org>
Subject: [PATCH 0/1] crypto: af_alg: Require Read permission for keys used by hashes
Date: Wed, 9 Dec 2026 17:33:15 -0800
Message-ID: <20261210013316.3475918-1-jamesburton@meta.com>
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
X-Proofpoint-GUID: UnuZBRDsZfOBzbkLsaTNW_bJan6VrQE-
X-Proofpoint-ORIG-GUID: UnuZBRDsZfOBzbkLsaTNW_bJan6VrQE-
X-Authority-Analysis: v=2.4 cv=YcsodARf c=1 sm=1 tr=0 ts=6b1a0165 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=855S8uPTkML1Oy45N9_h:22 a=HlvWdDjLbxPCL2b-GVgA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfX5OlyAJ29AHLR
 q4umpqeXHWhTazDhZO9w0E+cdYtCXt1ZZyF+yTlfyfhVNgSdT7ls0AExFcIL11XaECiWTQNJLQO
 UlmOFmoNsIcC6JfNF5JQoDXIGr7pDYc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwNSBTYWx0ZWRfX+fmGZiY9yss9
 GZkRbJo/+waH+C4mrxfFjVzCoflfW0FVpvFfwrIsG4QjjZ6kGHLDQDnCXVdeb4uIX5sq3/xBTne
 TkyYnAcfAWI4wDocyAaP2PzrU2nIgqLDHR/1m2m1MzKBAMCB3SmH9Oy7LLd6bX0XVFG27ugN3dv
 4XhugG0IkZJlH7mdax7Bj7TmTltrxOWT0LcKxeRO69DB5IIm/c92A7z8hIhP1236TfuT9BvCDbz
 kCO4iRno6uIWv86phn6nZYv7SYGPMf90ZjauI1XDQ5qGmCASh0n6JrdiLjQm5WwL1O3XNKztrrJ
 joXxdXdrfYLCr5AhPs+w6rWYlyUW9Iek/jZbNcZHspOmrXXVvPPxge5cXwC3Fzeg+WQqJmY4cB/
 JwQfIyjfcHY85bQ8GhDQa0iCVxxwlm7VMCIHd4F7T4KLfI/6BK8hYLt4Djo9JEIyVLfZlan36ER
 v2q5a3nmbbfjbrZyfJw==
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

