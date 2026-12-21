Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829930;
	b=U6uKxHyN0BQwEJUPtFoj6LpLZ/8b2TFUP7cPsrHPKC3u1rQBmSTEP2dk9Juct2yahZWS
	 oO6/47RqmGtoTkQEg4WBPNyd13ODWdvaE2eUw9ZizDghSv0q04KORD+fTpdOAfw2uIMR+
	 k1AAD201GSOtlspXLS00t6fW5QsSPnJ0hEcL4Wr57xx5596XweV62K9vnsOL6DkdwB1V9
	 QFuwdYPwyLRjqAGawnbe0ByvtlhOVtptXJwZVPWT1u2u8QhAxsKIO3hO/AZhxH9Y3TemU
	 WyqoaXOhVkNY+5nR17SK3G0V9agNIOuiXvOkvO+E3YJY97eQS+v7jhTgtak4JSeyaSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829930;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=gwM0i2Ni23FWLwCU7Zfso7EerbngMS7FueNw78I+wNA=;
	b=f/9XpPw0MQssTG1Ofb3IIo29wtyKvNiBQMi2jRolsZuBSTCA+ZgGhq1xsLKLEEoGr5OD
	 EzQXdnQyXgL1Pwx5XA17SQiIvsItDO+ZtTdzcFYrsztXUdl793Xyb/amZTAjJGNd8Ip0J
	 Pq1tyEb6UVPHk3znpI6flVaWwpkh3vnUucGXAjYaFf1oFDIz86dS9S6lzFXIItPXejlj/
	 XdLaB6iLg4cUIowGXxw2agDUMWTauMD3vxex7GEKSubbBGx+8rVBm1DB2QMtjzAZSjdm3
	 E/AKYSrQg0gEOLw9hcCF4D5eQfCsGBMCJKs9OEYmKpqfMgrX553I2GU/9Apml7/D5HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BEAD606A31A;
	Mon, 21 Dec 2026 05:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BEAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S2;
	Mon, 21 Dec 2026 13:12:06 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Bharat Bhushan <bbhushan2@marvell.com>,
 Geetha sowjanya <gakula@marvell.com>, Ratheesh Kannoth <rkannoth@marvell.com>,
 Srujana Challa <schalla@marvell.com>
Cc: linux-crypto@vger.kernel.org, netdev@vger.kernel.org
Subject:
 [PATCH] soc: marvell: octeontx2: add memory clobber to cn10k_lmt_flush()
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992656.3852368.5931671207507157862@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Cry3uw18CF15Wr4DWryUZFb_yoW8WF15pa
	yv9F1IqF4fWry7Gan7Ja4jyw15Ga18GryrJ3s09r1DuF17Ka4fuFsIkw4SqFy8JrZ09ayj
	qFW7GrZY9r9rXFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9lb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4
	vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE
	52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXV
	WUAwAv7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxG
	rwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Xr0_Ar1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Cr0_Gr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUgfgCUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Add `"memory"` clobber to `cn10k_lmt_flush()` in `include/linux/soc/marvell/octeontx2/asm.h` so prior `memcpy()` / store writes to the LMT line cannot be reordered past or eliminated before `steorl`.

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `include/linux/soc/marvell/octeontx2/asm.h:33`

```c
 * STEORL store to memory with release semantics.
 * This will avoid using DMB barrier after each LMTST
 * operation.
 */
#define cn10k_lmt_flush(val, addr)			\
({							\
	__asm__ volatile(".arch_extension lse\n"		\
			 "steorl %x[rf],[%[rs]]"		\
			 : [rf] "+r"(val)		\
			 : [rs] "r"(addr));		\
})

static inline u64 otx2_atomic64_fetch_add(u64 incr, u64 *ptr)
```

Analysis:
inline-asm clobber omission in `include/linux/soc/marvell/octeontx2/asm.h:33` (`cn10k_lmt_flush`).

Verification:
`aarch64-linux-gnu-gcc 13.3.0 -march=armv8.1-a -O2 -S` on an extracted `cn10k_lmt_flush` pattern confirms GCC eliminates an LMT buffer write preceding `steorl` when `"memory"` is omitted; adding `"memory"` preserves the store before `steorl`. Full kernel driver build was not run.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/include/linux/soc/marvell/octeontx2/asm.h b/include/linux/soc/marvell/octeontx2/asm.h
--- a/include/linux/soc/marvell/octeontx2/asm.h
+++ b/include/linux/soc/marvell/octeontx2/asm.h
@@ -33,7 +33,8 @@
 	__asm__ volatile(".arch_extension lse\n"	\
 			 "steorl %x[rf],[%[rs]]"		\
 			 : [rf] "+r"(val)		\
-			 : [rs] "r"(addr));		\
+			 : [rs] "r"(addr)		\
+			 : "memory");			\
 })

