Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486709;
	b=dnSUCbCw07si8y/FYfI3ELzBUsGbZOoed/WOki3Cge0GkVs245oTJ2sOVKCJixSr4sr4
	 QHilxUEaA+p4PXtAOiJmQodsob0Ts8ozow+RMYHGp9iGhiPAHLKenZYOOFYRZv8pZSyjB
	 Osk4reuqzl8rfnnweP4TfmBQq+GuTQwZsKNV2Si9t0IlZXqJfTj33zRAV0avTt1JKON+G
	 VhlQipmn2O9a7xl7HhOrDsWZPusmL1DbgdU28Y2I//OY49Z2lwxcpoLl0jRAaDUFlJrQG
	 Qem0APdxF60W3tH4LcKtxaJ+ijpNa4Dfn2YtpID7EnbYLTWkCSsgCMmSbXm2QcK9N2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:X-Google-Original-Date:MIME-Version:From:To:Cc:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=j+OwVgITvbYV3ccfyjnwcP2d4pBHiJ6Detw+FMiX3cY=;
	b=yeUZoc50ILLr6z7NBT3ty7sQYSrYiFdFaBKkeEXvX/JmCFIsJOBSvrmD85flF7Z7Mju5
	 bMX5ht/fG6HJxWlmUZy3kKVbg0oeIOPYUGiA6Uz6mZaChlLFvyhHSxUVO0IuWB6lubL+L
	 5blZhyMaJ5WLp+XDMvqrLfTHO2xqs42cThDvDOJ/Pn/+zgPBurO31Q9oiWXtuo4/K2/Bt
	 kLn5S6csO3C+xw0qgCtkFEGgHxTgw8cWhiFqwC9NhgBnJgEdHKr1LEgawZGi8UlkOS0ZI
	 wp+6jhbLN4hRJewgRmB0VOqTygu0vaq+YFrti8t30SL/CYRgOMM4dybBOQsgPefF4Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dINHGAGB;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE64606A31F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 19:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DE64606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dINHGAGB
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c567aacc198so813840166b.3
        for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 11:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798486708; x=1799091508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j+OwVgITvbYV3ccfyjnwcP2d4pBHiJ6Detw+FMiX3cY=;
        b=dINHGAGBONJwSi0bcIoOfCDAlmoM85j9zDIfY5ZrqSaeGN94S9bcCChp2GVWLYsvw8
         slq3fbqPcouAwzq5o5iIhd/jNkssfeJf9CMVy7GJZs3ukRTWzL74Sl6nwDIJKHp/IwFO
         7RIY+H4UB1q1sso1epf5CanlFfrSlGAoViJkAf72iqUfu5YPLmwIC6n+jGiTfaM1oJjJ
         9OLwQ27GShRq0WC5diDVbdd7KqqbsbMioz4B5NAyF/ZG1oQWAxz7CXREZzK5rYNUipy3
         h/FlG/+0u136sgc2u7xqDygRv7pDJI914DaB0wuJUsN5B5B4TI5GOL/LMe7fJh9Ewldy
         NHXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486708; x=1799091508;
        h=content-transfer-encoding:content-type:subject:cc:to:from
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j+OwVgITvbYV3ccfyjnwcP2d4pBHiJ6Detw+FMiX3cY=;
        b=JD+3JxatN7lU5plT7E5bZs6tI8oRyGSBRIxNgw1M4gH3cqUGmeKqRb3PSDuMW+vt23
         OYIrZiv9Wpkq1Y0Qda03UVAkdWWhsnFyRtxLX2FY5UjQpVpwaT+o1eB5AN5GFrRfGFuC
         8c3r7V2CCDrNdoITx6y/7rSDte2X1nWxg5A8cJ81P9zqHj0wg4HzenINsq84P1LDkD3e
         14/TgVgBCbPuCB9NvwoPVJ0sCWtV+NxjEgFkc+8IH6Mk22xMt8F30wQdTv9L6jSiJwb8
         VhfFdrW6eYSXK0IR1QgDJrCXOCurP2l3jabo0WwvATofibXBMjWBMUH2crML1v/Qb8dq
         O7Cg==
X-Forwarded-Encrypted: i=1; AL+hErHE5Z+43PdQwEeDzQgtPNHoF91iEW2pcQYVGFblDVaLkf8dpOX6jy6sMIzH6n+pZkLheRmDzsp+C+E3qP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF57lB7BuTKRmTCwX/TOjFvWVAPhRwquBeBeR+53WYuuRZydAVj
	VGYyYmHV4JRcSLl1LIGRMtkDcYXqJMDH/Ius9CzolQVp3qAcqmj7XgJZ
X-Gm-Gg: AZFdTZfHpFGu6Gv/Omcy9eA78fzvzpEP/hrrUzqkMIVLYmtqXcTDHbtiAfVV+MIzmyZ
	ZSFg9yi+rFHalABtIaa4RiqyqjQ/PjntVTVJbfPUpAXV8Z3Y84tILJGflMR6Sgxxl2Hm3XvHZy3
	Tde1vzRuZcI+QBuhaHPX/jF3SYk+xXBCF/W7Xdgdn6lo688MsBmqCS7PKzPi2qCLMYYVN0XAwC6
	1wKs7zo9/btpCzueAMa/1wDtik4ewsbCAcPeBB31SLDtqHfsk6PYDojaATip3GW8LfcLZCexLVA
	0c46dobhEX1Bq33iV+m6ow5C00vSXLctAOFNSbbmTuNIYhmwjyg6yGsi+88YrSYli41Bhu/SWx5
	Tzmz1XzSqKg9LimgxYRPXMAOMbyMRKpAkoM7qfKX4pg6H/x9NfB5vdBZkfMNhdRsWnDjldnpu7I
	WGUx8nhEwnPc2HQhLAp+3zqgLGYr051xka/3AbUiO70M0hPdq3hPH88jqznJHvwdvgfFJlpSHUd
	2gOL0ridGkgPe2AnWHIp028ovXuOHW5xFJ0OKb8TTxfNM2okD6IAKxsudRpsi7IQhy/iGWYe5Hy
	PqBV+zc/S2AMJyW84TuHfThQnNTbxF7bLKfS1LHNcuqx0WOZjbNRhocxlQRy+8k1XoF399Zn0ty
	eSo5g6dT7QiSaWurDqw==
X-Received: by 2002:a17:907:1991:b0:c2e:2252:6ddb with SMTP id a640c23a62f3a-c59ea7be66amr1175334466b.10.1798486707649;
        Mon, 28 Dec 2026 11:38:27 -0800 (PST)
Received: from DESKTOP-KDM0M95 ([2a02:8109:9e24:6300:208e:43:539d:4fcc])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4a6sm813845366b.14.2026.12.28.11.38.27
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 11:38:27 -0800 (PST)
Message-ID: <6b32bab3.41e00365.2c7bc2.63fb@mx.google.com>
Date: Mon, 28 Dec 2026 11:38:27 -0800 (PST)
X-Google-Original-Date: 28 Dec 2026 20:32:45 +0100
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
Subject: [PATCH] lib/crypto: curve25519: Hide remaining secret masks from
 compilers
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable

GCC 16.2.0 turns cmovznz32() in fe_freeze() (curve25519-fiat32.c)=
 into 2=0Aconditional branches at -O2 and 3 at -Os, on riscv32, 3=
2-bit powerpc and=0Abig-endian ppc64.  They depend on the borrow =
of the last subtraction,=0Aand so on the result of the scalar mul=
tiplication.  For example, on=0Ariscv32 at -O2, with one unrelate=
d instruction left out:=0A=0A	srli	t2,a6,0x1f=0A	li	t4,0=0A	beqz	=
t2,1f=0A	lui	t4,0x2000=0A	addi	t4,t4,-1=0A1:=0A=0AGCC sees that t=
he mask -!!t is either 0 or all ones, and simplifies=0A"mask & C"=
 to "borrow ? C : 0".  GCC 13.4.0, 14.2.0 and 15.2.0 and=0AClang =
21.1.8 and 23.1.8 do not generate these branches.=0A=0AThis is ha=
rdening.  The borrow is 0 only when the value is at least=0Ap =3D=
 2^255 - 19, which practically never happens, so the branches go =
the=0Asame way for practically every key.=0A=0Aformat_fcontract_t=
rim() in curve25519-hacl64.c also applies a secret=0Amask in the =
last reduction.  None of the compilers above turns it into a=0Abr=
anch on riscv64, arm64 or x86_64.  Hide it as well, as a precauti=
on=0Aagainst future compiler optimizations.=0A=0AUse OPTIMIZER_HI=
DE_VAR() for both masks, as already done for the swap=0Amasks.  W=
ith GCC 16.2.0 on riscv32 and riscv64, no conditional branch in=0A=
the two files depends on the scalar or the point any more.  This =
was=0Achecked in an emulator that tracks all values derived from =
them.  The=0Acurve25519 KUnit tests pass in QEMU on both architec=
tures.=0A=0ASuggested-by: Eric Biggers <ebiggers@kernel.org>=0ASi=
gned-off-by: Arash Razban <arash.razban68@gmail.com>=0A---=0A lib=
/crypto/curve25519-fiat32.c |  1 +=0A lib/crypto/curve25519-hacl6=
4.c | 13 ++++++++-----=0A 2 files changed, 9 insertions(+), 5 del=
etions(-)=0A=0Adiff --git a/lib/crypto/curve25519-fiat32.c b/lib/=
crypto/curve25519-fiat32.c=0Aindex e503d8b..4a12544 100644=0A--- =
a/lib/crypto/curve25519-fiat32.c=0A+++ b/lib/crypto/curve25519-fi=
at32.c=0A@@ -102,6 +102,7 @@ subborrow_u26(u8 /*bool*/ c, u32 a, =
u32 b, u32 *low)=0A static __always_inline u32 cmovznz32(u32 t, u=
32 z, u32 nz)=0A {=0A 	t =3D -!!t; /* all set if nonzero, 0 if 0 =
*/=0A+	OPTIMIZER_HIDE_VAR(t);=0A 	return (t&nz) | ((~t)&z);=0A }=0A=
 =0Adiff --git a/lib/crypto/curve25519-hacl64.c b/lib/crypto/curv=
e25519-hacl64.c=0Aindex de820a5..40afcb5 100644=0A--- a/lib/crypt=
o/curve25519-hacl64.c=0A+++ b/lib/crypto/curve25519-hacl64.c=0A@@=
 -703,11 +703,14 @@ static __always_inline void format_fcontract_=
trim(u64 *input)=0A 	u64 mask3 =3D u64_eq_mask(a3, 0x7fffffffffff=
fLLU);=0A 	u64 mask4 =3D u64_eq_mask(a4, 0x7ffffffffffffLLU);=0A =
	u64 mask =3D (((mask0 & mask1) & mask2) & mask3) & mask4;=0A-	u6=
4 a0_ =3D a0 - (0x7ffffffffffedLLU & mask);=0A-	u64 a1_ =3D a1 - =
(0x7ffffffffffffLLU & mask);=0A-	u64 a2_ =3D a2 - (0x7fffffffffff=
fLLU & mask);=0A-	u64 a3_ =3D a3 - (0x7ffffffffffffLLU & mask);=0A=
-	u64 a4_ =3D a4 - (0x7ffffffffffffLLU & mask);=0A+	u64 a0_, a1_,=
 a2_, a3_, a4_;=0A+=0A+	OPTIMIZER_HIDE_VAR(mask);=0A+	a0_ =3D a0 =
- (0x7ffffffffffedLLU & mask);=0A+	a1_ =3D a1 - (0x7ffffffffffffL=
LU & mask);=0A+	a2_ =3D a2 - (0x7ffffffffffffLLU & mask);=0A+	a3_=
 =3D a3 - (0x7ffffffffffffLLU & mask);=0A+	a4_ =3D a4 - (0x7fffff=
fffffffLLU & mask);=0A 	input[0] =3D a0_;=0A 	input[1] =3D a1_;=0A=
 	input[2] =3D a2_;=0A-- =0A2.43.0

