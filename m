Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491024;
	b=qy9C+7e6DV4zkAARunIQmTy19tXSj1N3AqxsXQkyLp7/WevJ75x5YW2VLCBCfxCb/1ye
	 +PluBAbaspCyrny4GCBVFk3zEmNd0F6UMeFMW049JX01upg5H2SM1ipMfrYAJcd5JZ/5n
	 ayqwkjE7AEHSSl07CHCOwtAoViG7j+PIEYGBW16qktqRXODowui5iySzyG9jaiqUBQBDe
	 6xgUcS0hgB1UZ4ylXd30c2jlQ/I4jGPXVtvJa4jYs/3CrxdayymOVRAwyR2qrghHmMfDX
	 xv4cXZNLBllseBft0Pk5do+jnikzW2saiXQubHRuQED3PoQR/6Heqhm7+nopJ1p1lDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:X-Google-Original-Date:MIME-Version:From:To:Cc:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=S9djNh1dTmGnbMkCo4OlTIq0GONPF5rF1n1ETu8fJMs=;
	b=F3cIKTj1olConDrUyw/Qcf9keiEI9zMCPzJYYDa4qx/SiK/fy+VWPbjz1Vw3vpapuFWA
	 JlJr7nj8SCTlog9+gvG37IGrxGt+xFOuWZidLGiriOvt3nOerOZ8ukMdJ4izeDEf73SRV
	 e2/9uyZb16HPyooT4havSqJf63KNzrhO7RF9d9CwQm5VkQE6+Sxf55rOfyhBIaAvkuslr
	 8P2mAG5lbTTdocwQHrbSvQDSbO7Y8yRZFSUplRQhL8VhfijT/19g5ozFsd1q6ZKiaNFsw
	 XHAvWDHx5y7NTOnhuhTOl++yQ/JAq+F1YZrJeezL7newWjunG4q7OmeoEX7H/wOnx2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYGxtJm+;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA19606A686
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 20:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA19606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYGxtJm+
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so8126895e9.1
        for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 12:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491022; x=1799095822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S9djNh1dTmGnbMkCo4OlTIq0GONPF5rF1n1ETu8fJMs=;
        b=HYGxtJm+0tjSB/V5DDqQQhHRVmYAV5d4sYPJPz8a8T4Sy7qXISE9elpd5nAqybKuEl
         NHq3qIoeOynLcAnLlTHTUlEgjWS8l5bGDN1BPRpvyZmICVhxSOcA0vhfWOiwIgXYRwrW
         /nZIGzA97h8tRdWIvhKkjMN3FL+SbZ0PQPc0+fXon0GjF625IrgVa64ERYkTjBJj9xJq
         IlPZxQp54WIU0af7xT/0liQH71e5HkNLKXx2X5+DZsHZ02h1Tqp/a6C8y6SMtwt4UBbB
         vtCMPtjeGfAAC3OUqkYM2pnUy16bKw46HIGI+yjkDVTrLG+tCUKTkJEz6m0yf0IISy5B
         eACw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491022; x=1799095822;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S9djNh1dTmGnbMkCo4OlTIq0GONPF5rF1n1ETu8fJMs=;
        b=TO3EZLEi4vt+9C7g2UYXKwrS0Gzfc1PbDrFZx8KAg5VdS4oFjsaOxxMJJZCKxsDUjI
         rRDhizZgadQp2g+jjV+6mLKJwFIe/1r5PvH8AthNlyFW3UofbrIgkuX+yYB06DFjf2jz
         Ln4HG0KF40ZOnuMuy+eqX+abAwoDScUdj1EJ5o9umf6B/0yH+gSRiPjrLQ0JXFv2SgNI
         liNeCZJCdxT+b40gd7npcEXo7wf7fYC90aZYecxnvG/hQlCNtr3Izh8IdX8274Asew+A
         +OBEzfbz2p6+Goe9Fgq1bK5e6MJOfYRGJHGM7N71Ng1tHvY49nJQIZR8mZ/eqvpRTCDn
         +QJQ==
X-Forwarded-Encrypted: i=1; AL+hErFcv52KykWlJVKfB+UEZYJMAQHI05ftwxgRuEGPAqNJgyAOINP5kY3g/Cz8M1dqwx1MqbdLD9HOq7q9c1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFlejhq2O21SWK/PJfpbSLipXrJTyTSV2FWPImkfyRVrB43CEC
	qpMW6WzgXk85+lZAiUNcTBrfpeG8xsGG4qNy0aOalQaJL/i/sLfthzXh
X-Gm-Gg: AZFdTZcW4UiI9KY7nSEd/NwV1r4Qy7aDRsAzBPyFDowRGwwJsGat+ZszWfqnQOfJvh5
	oqRX4KFpVknuiuLyIDnMV42OJGycE4LDcOdbf29BbE6TPMRxifTsg2TOJ90TRWxMp03BKOxZLjU
	h07WUos3zGUxnAZjrNdF9FC+YsKQQtSCvZFXtdioF/rJJAulhNvITct/+GNePlOp/y7uCpnO/8F
	j+cNm0k0nJHG/aLuYWGpXJVipiUcAhd+b8rcabxhGIqx5EnoDSw+yURPd/VD5f4pIGbnhKleDFE
	cGzyawot4f+dHIkEvDXVbAv25DeVwKMDoBPijVI0ROmAGtENF6AZ4ow9bBVkwPAkqpOdOEBdbSV
	EJA0AW8nQUR3jEonhNrGtB55En8TPOzqqoY92vJDnSHW7EqgDIml8QA59jaIllG7VAjWhMB3fWU
	FpM1b0KrY9kqww+8Lbe2LqG5gePhlc2DeeYZ3Ax9luVbXbiqXRiWTWT2lUChz8TSe9mYdTBi8Ss
	IGDbHCiQGy0/wLmtNu8A9ha9KakBtf64TLvyonxVqRAPor0OFF+OiG41TRNsZ0s7OC/7WFlCPCj
	zGxS2Z7t4moFP7A+Eh4GDD1wq9HSEMCv0hSZ6ZGHpl656kVQaIWhafBkPJFps2wmmubwQgw08oU
	EKBARGeN0jWxbj/fVNg==
X-Received: by 2002:a05:600d:1a:b0:4bd:c6db:18a5 with SMTP id 5b1f17b1804b1-4bdcf80d1a5mr275968255e9.0.1798491021988;
        Mon, 28 Dec 2026 12:50:21 -0800 (PST)
Received: from DESKTOP-KDM0M95 ([2a02:8109:9e24:6300:208e:43:539d:4fcc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm39024421f8f.55.2026.12.28.12.50.21
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 12:50:21 -0800 (PST)
Message-ID: <6b32cb8d.877f6ce7.27b06c.6c17@mx.google.com>
Date: Mon, 28 Dec 2026 12:50:21 -0800 (PST)
X-Google-Original-Date: 28 Dec 2026 21:44:40 +0100
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Arash Razban" <arash.razban68@gmail.com>
To: "Eric Biggers" <ebiggers@kernel.org>
Cc: Jason@zx2c4.com, ardb@kernel.org, linux-crypto@vger.kernel.org,
 linux-riscv@lists.infradead.org
Subject: [PATCH v2] lib/crypto: curve25519: Hide remaining secret masks from
 compilers
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable

Two more places in the generic X25519 code can get conditional br=
anches=0Athat depend on the result of the scalar multiplication. =
 This happens=0Awhen the compiler sees that a mask is either 0 or=
 all ones, and has no=0Aconditional move instruction to use.=0A=0A=
cmovznz32() in curve25519-fiat32.c turns the borrow of the last=0A=
subtraction in fe_freeze() into a mask.  GCC 16.2.0 compiles it t=
o=0Abranches on riscv32, 32-bit powerpc, big-endian ppc64 and s39=
0x with=0A-march=3Dz10.  On riscv32 there are 2 branches at -O2 a=
nd 3 at -Os.  This=0Ais one of them at -O2, with one unrelated in=
struction left out:=0A=0A	srli	t2,a6,0x1f=0A	li	t4,0=0A	beqz	t2,1=
f=0A	lui	t4,0x2000=0A	addi	t4,t4,-1=0A1:=0A=0Aformat_fcontract_tr=
im() in curve25519-hacl64.c combines five masks from=0Au64_gte_ma=
sk() and u64_eq_mask().  Clang 21.1.8 and 23.1.8 compile them=0At=
o 3 branches on s390x with -march=3Dz10.=0A=0ABoth places belong =
to the last reduction modulo p =3D 2^255 - 19.  For a=0Arandom re=
sult, the chance that one of these branches changes direction=0Ai=
s below 2^-46, so they go the same way for practically every key.=
=0A=0AUse OPTIMIZER_HIDE_VAR() on the masks in cmovznz32(), u64_e=
q_mask() and=0Au64_gte_mask().  Hiding only the combined mask in=0A=
format_fcontract_trim() is not enough.  The compiler then still k=
nows=0Athat each of the five masks is either 0 or all ones, and c=
ompiles the=0AANDs between them to the same 3 branches.=0A=0Alib/=
crypto/x86/curve25519.h has copies of the two functions, eq_mask(=
)=0Aand gte_mask(), which store_felem() uses in the same way.  No=
ne of the=0Acompilers tested creates branches there, but nothing =
prevents it.  Hide=0Atheir return values as well.=0A=0AWith this =
change, no conditional branch in the three files depends on=0Athe=
 scalar or the point in any build tested: riscv32, riscv64, arm64=
,=0Ax86_64 and s390x (z10), with GCC 13.4.0, 14.2.0, 15.2.0 and 1=
6.2.0 and=0AClang 21.1.8 and 23.1.8.  An emulator tracked all val=
ues derived from=0Athem.  On powerpc only the machine code was in=
spected, and the branches=0Aare gone there too.  The curve25519 K=
Unit tests pass in QEMU on riscv32,=0Ariscv64, x86_64 (generic an=
d BMI2/ADX code) and s390x.=0A=0ASuggested-by: Eric Biggers <ebig=
gers@kernel.org>=0ASigned-off-by: Arash Razban <arash.razban68@gm=
ail.com>=0A---=0AChanges since v1:=0A- Hide the return values of =
u64_eq_mask() and u64_gte_mask() instead of=0A  the combined mask=
 in format_fcontract_trim().  With v1, the branches=0A  with Clan=
g on s390x (-march=3Dz10) were still there.=0A- Make the same cha=
nge in the copies in lib/crypto/x86/curve25519.h.=0A- Describe th=
e branches on s390x in the commit message, and no longer=0A  call=
 the change for format_fcontract_trim() a precaution.=0A=0A lib/c=
rypto/curve25519-fiat32.c |  1 +=0A lib/crypto/curve25519-hacl64.=
c |  4 ++++=0A lib/crypto/x86/curve25519.h    | 10 ++++++++--=0A =
3 files changed, 13 insertions(+), 2 deletions(-)=0A=0Adiff --git=
 a/lib/crypto/curve25519-fiat32.c b/lib/crypto/curve25519-fiat32.=
c=0Aindex e503d8b..4a12544 100644=0A--- a/lib/crypto/curve25519-f=
iat32.c=0A+++ b/lib/crypto/curve25519-fiat32.c=0A@@ -102,6 +102,7=
 @@ subborrow_u26(u8 /*bool*/ c, u32 a, u32 b, u32 *low)=0A stati=
c __always_inline u32 cmovznz32(u32 t, u32 z, u32 nz)=0A {=0A 	t =
=3D -!!t; /* all set if nonzero, 0 if 0 */=0A+	OPTIMIZER_HIDE_VAR=
(t);=0A 	return (t&nz) | ((~t)&z);=0A }=0A =0Adiff --git a/lib/cr=
ypto/curve25519-hacl64.c b/lib/crypto/curve25519-hacl64.c=0Aindex=
 de820a5..801fe20 100644=0A--- a/lib/crypto/curve25519-hacl64.c=0A=
+++ b/lib/crypto/curve25519-hacl64.c=0A@@ -21,6 +21,8 @@ static _=
_always_inline u64 u64_eq_mask(u64 a, u64 b)=0A 	u64 x_or_minus_x=
 =3D x | minus_x;=0A 	u64 xnx =3D x_or_minus_x >> (u32)63U;=0A 	u=
64 c =3D xnx - (u64)1U;=0A+=0A+	OPTIMIZER_HIDE_VAR(c);=0A 	return=
 c;=0A }=0A =0A@@ -35,6 +37,8 @@ static __always_inline u64 u64_g=
te_mask(u64 a, u64 b)=0A 	u64 x_xor_q =3D x ^ q;=0A 	u64 x_xor_q_=
 =3D x_xor_q >> (u32)63U;=0A 	u64 c =3D x_xor_q_ - (u64)1U;=0A+=0A=
+	OPTIMIZER_HIDE_VAR(c);=0A 	return c;=0A }=0A =0Adiff --git a/li=
b/crypto/x86/curve25519.h b/lib/crypto/x86/curve25519.h=0Aindex 5=
c0b840..9ab8125 100644=0A--- a/lib/crypto/x86/curve25519.h=0A+++ =
b/lib/crypto/x86/curve25519.h=0A@@ -17,7 +17,10 @@ static __alway=
s_inline u64 eq_mask(u64 a, u64 b)=0A 	u64 minus_x =3D ~x + (u64)=
1U;=0A 	u64 x_or_minus_x =3D x | minus_x;=0A 	u64 xnx =3D x_or_mi=
nus_x >> (u32)63U;=0A-	return xnx - (u64)1U;=0A+	u64 c =3D xnx - =
(u64)1U;=0A+=0A+	OPTIMIZER_HIDE_VAR(c);=0A+	return c;=0A }=0A =0A=
 static __always_inline u64 gte_mask(u64 a, u64 b)=0A@@ -30,7 +33=
,10 @@ static __always_inline u64 gte_mask(u64 a, u64 b)=0A 	u64 =
q =3D x_xor_y | x_sub_y_xor_y;=0A 	u64 x_xor_q =3D x ^ q;=0A 	u64=
 x_xor_q_ =3D x_xor_q >> (u32)63U;=0A-	return x_xor_q_ - (u64)1U;=
=0A+	u64 c =3D x_xor_q_ - (u64)1U;=0A+=0A+	OPTIMIZER_HIDE_VAR(c);=
=0A+	return c;=0A }=0A =0A /* Computes the addition of four-eleme=
nt f1 with value in f2=0A-- =0A2.43.0

