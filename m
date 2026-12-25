Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160339;
	b=12kXdH7l44CqDJKzfzogcOasPZ7RYhOhuGXo3x44Xy661yiFHoWrEQzmbTVXuR7PJVFE
	 i25CChZr7HCjCKyviOlxOwVbSW+ycmtebxMIYm1c3PqeOPvvsvPbDjDqCAp+CCuCJr1lx
	 61egNU3lg+6xSU+r0MxQZLEnCM54RBxLXDpuOg7IQXxkNRj/4EUm6Tyg+nb2PuBtiX58N
	 1gJjxIa6VBrCHXrJL1aZPPVv0DU0uK/ymwYcH0wDA1ynbN/+SmmYkTxZJPq2RxQTdgWlV
	 fb+5XWLh02tSnS2F5EoumiTBPCNQlnu7bDJnjOtfN+Jq7MZ7f7vQDGYRgYbGPdNDCUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
	b=L/OyNWzk1fs0qLYzQOpxxisT2hkajwJ2SsxU7C8CwFnRTWUPnn5UqE28WOcroXTp6A5r
	 njPWVkRghjdOo8HXCyhaZ7VeQlmncDXSDl6UO2Ikd+atyVZBp/Y10GOaTMIsVhA46WyfB
	 zZMkgP7K14eE1IJ2o9xLnIuleQ0IzzzlqgBcuU7w7pEfC+TeYcHifkrf7zwOIN1Sie8AL
	 S1F/ZMP15PU+VCJUHN4JkEnkzqix8iQoIjbFCs6/ov0VORvKYmk61vKOvrwTBjMG3QLMW
	 Rraxxpxv01PU4wUS4pLiQBdDbWhJlnZ905B1GK38WgjPR79xVdtkCeAUH1w7levKY/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ik9yL+4U;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B351606A333
	for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 00:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B351606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ik9yL+4U
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so22082635e9.3
        for <linux-crypto@vger.kernel.org>; Thu, 24 Dec 2026 16:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160337; x=1798765137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
        b=ik9yL+4UrNC8vBvVk5FXC/5DfI//6Ud/L4/OCc3ZqTVXkzdcET1fAq73E0c5w2Fgv7
         ixEORDbdiNwBu5RdV1rAa13c4SDkALiSQx/h+by5DgQRp4Ox2XYadLaLrtfwpK9p3nrn
         bIEBglkcnxdvnULZ1OD9nii1v7iNKMzyUbhvGhzcK5DSXgeiJa82p419/iWMSLRTPbwH
         W8H/+SgVWEcvjnDCxcNLQybOlXMc96RdKOyeCqZ0xSR+Tuyi1FFSHVGaGObJMUit8a+F
         sIcD6Al8jY1eBGBM8j/SZjfWYPOwQk3N/qMBOq/LpjQapEvHNTTB+VvxD+VlLzufWJiM
         Q5Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160337; x=1798765137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
        b=I8UHYMKWJNDzFuefT6s4kVJTFkPjADwGr1OxvzNwS4mQMRZEA3HhT4PeEfZk3N+7NZ
         xw8lULfnK1cpwrYTfLSx17i9mqiPUaIBRWFiB8UQBhRzSIejVP2OXxb8uz5xzIiR+Q3D
         M5fGHDD8/alERZfD5uKtZ2LPc1+u5yuOSmhawoNeCdQqugW84F2PrsAxZaPrc7BgnjVR
         xTMILZxQMFRfbrbKEXI1xJMOcU3Pg+LxhE2ozMuUmZdg73j+M23LObp57muokEMa9VFS
         rymgoBi/aPz4rI45chjjQeBt97T73VcgBsoWm9UR1ffhP6E+kS8cOZPX7ftPV+2n/EV0
         +PPg==
X-Forwarded-Encrypted: i=1; AL+hErGBIeErdKpZU/bBe11+eSvkWADsoTYbR2SpEB/KjO4bZfoDQQB2bGFijj4o73TgFdo7ib1/33vz48YtbcU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfko7dG1pThUqtUwj7oeb1FHaq8E/tbMjf6ee4jCWSgfkQKcN7
	oYU+n29+5oqasWNo1pqTY/ANlJ4pu7SZNP6LVssmpane7o1HYPytvJTa
X-Gm-Gg: AZFdTZfH90L+us+Bn/sW/NbFt/fNzLuE9toLsirtsZNd6/eFWoNf8NRNM5MX/OEADne
	yeKU6T/4t34GUchZH6dQ7SGE4N9iM8aKH1vnCD8zTheBp18NaWg4Axw6Jk7ITcaCobOm//M3hEf
	qlvqH8yH4Q8O2hntx1sriGVoPRo1DtQC3QQpvtUKrFzXLSRcvayP7YCzBEcbVRJ7wgfBC5rphNJ
	xgGWucXXUnjj/Kv9rAAPis8EQPOKmWAZtIdkqCng8hce7NxiOFCl7zvCnX+5Yf6HRBLXZjRMeVu
	AXj58nz3EKdQWd2MMJgu3yM9D36rV1/LLpAN4RO4/rG1oczH3OgqD7lfpZ83DJ9lLeYptn2A8OF
	v0WfMqm+KhSM7SyHNPJ5t6sWQhMqA73w6JkIfEa2jyOsKgFpNBzfiMbUD6TkbgnNgeXnfM6i1bf
	cU5flhI9Edb5qx873XBPmAcFwnRpXT/ngm+UNoZ5TaSTmgBTWHDIAk4A4dcEMlwG+4txLn4vNYe
	Xuf/guLRou3dKxh6zW6aVfKzZm9HED6eGyFDhWE6mOxBnvFZtbNLv4vXb+FicewUP8Ew06WchAo
	kgClCDm35/NscpJdRf7WMIUybNrerjI1cTGOIP1LNeQ1dBgk+94HFD4RrzDC+nsGfKl4xJ4senK
	lBs5LthoweEsBmIwQjae6TMbT1UvEDPXvRpwJPBVFAOWiRNZiT0GS09k7xjJ9Ths+zMHkXoycwV
	d8PGqlqJoTfzQDCa/YPCUNplkEXiuDsOI2y8KWz94i+QyYUFLKU5ScS1XAEaOLIf+n/jaIJf9hl
	vZWpEeVmdRwmpO5cNg+g1kS
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bdcf80af8bmr180131915e9.0.1798160337470;
        Thu, 24 Dec 2026 16:58:57 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:57 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Breno Leitao <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	linux-crypto@vger.kernel.org
Subject: [PATCH v2 1/4] powerpc/85xx: Use -mcpu=8548 to build for e500 cores
Date: Fri, 25 Dec 2026 01:58:51 +0100
Message-ID: <20261225005854.61216-2-pepe.schlehofer@gmail.com>
In-Reply-To: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
References: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Since commit 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig"),
clang stops with an error when it builds a kernel for e500v1 and e500v2
cores, because it does not know the 8540 CPU:

  error: unknown target CPU '8540'

Commit 4b10306e9845 ("powerpc: Disable CPU unknown by CLANG when
CC_IS_CLANG") took care of the other unknown names, but missed this one.

Both compilers know 8548 and clang maps it to its e500 model, so use that
name. The 8540 has an e500v1 core and the 8548 an e500v2 core, which adds
double precision floating point. This does not affect the kernel, which
is built with -msoft-float and does not let the compiler use SPE
instructions. With mpc85xx_smp_defconfig, GCC 8.4 and 16.2 generate the
same code for both names in arch/powerpc, kernel, mm and lib.

Change the prompt too, because the option covers both cores, and the help
text of CRYPTO_AES_PPC_SPE, which names it.

Fixes: 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/crypto/Kconfig            | 2 +-
 arch/powerpc/platforms/Kconfig.cputype | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/crypto/Kconfig b/arch/powerpc/crypto/Kconfig
index b247f7ed9..28ab15a4e 100644
--- a/arch/powerpc/crypto/Kconfig
+++ b/arch/powerpc/crypto/Kconfig
@@ -15,7 +15,7 @@ config CRYPTO_AES_PPC_SPE
 
 	  SPE is available for:
 	  - Processor Type: Freescale 8500
-	  - CPU selection: e500 (8540)
+	  - CPU selection: e500 (e500v1 and e500v2)
 
 	  This module should only be used for low power (router) devices
 	  without hardware AES acceleration (e.g. caam crypto). It reduces the
diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
index f0adbf7ec..0b566f2e9 100644
--- a/arch/powerpc/platforms/Kconfig.cputype
+++ b/arch/powerpc/platforms/Kconfig.cputype
@@ -222,7 +222,7 @@ config G4_CPU
 	select ALTIVEC
 
 config E500_CPU
-	bool "e500 (8540)"
+	bool "e500 (e500v1 and e500v2)"
 	depends on PPC_85xx && !PPC_E500MC
 
 config E500MC_CPU
@@ -259,7 +259,7 @@ config TARGET_CPU
 	default "e300c2" if E300C2_CPU
 	default "e300c3" if E300C3_CPU
 	default "G4" if G4_CPU
-	default "8540" if E500_CPU
+	default "8548" if E500_CPU
 	default "e500mc" if E500MC_CPU
 	default "powerpc" if POWERPC_CPU
 
-- 
2.54.0 (Apple Git-157)

