Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908270;
	b=ko7CsyJA2GGro+yANpskE3j3Tcb+hIx4P51DRU8Rva+4YX1FbMPmGC/gFXeT93uPu3Da
	 Q8i8x+aRuxfMfO+dquylrJesYKm+a0wJ5a/0EEbYzqHyw7i4aALe5QzRl4W/ucdFyYlfO
	 YsArejU/+22j8pa9ttMWvAy7DplN85iqmt/6XlrfojruhF073woLGPIN05VSUoH3AV6qE
	 3hDIULTgfcwzFQWCadWo592wp9kLA3E1INdjcE5hw08g40MHQH9XEGv3UcV5T7rGbwwc4
	 mABG7zZdicu1/d435AHVLx+pJvdjtpauBelKrCuLNW4ZjdqvS1X5NoK3WpG1tS7Jj8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908270;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=m9E3MuPWXeEz67MAbaDAAhUtj6+jmML2cWyKMIamsOE=;
	b=YJ2bpYdg/1ihzIhIAB/vsDfdO/4TKMQXQ8bWJwb4/St1RegY3BRjUzzph3sLnvMZJn5I
	 SzevlOSc9RKVwnrd7/47yAK0h7kUJdIDYUQlZdVKJknohm8ZmCyylxgePi4CIlrD5EL7r
	 fepxky1kh/191tKw7MD5/QykQdH2o4RvprFSJwecvurAAlFCBqBBLAq1449epkqkLXeLB
	 9MGUQhelSep3SJRBOgf+il58PsojhctnV27smAn3cL/Rt3Ke1fJGTI7epiWF44D1XB2Fo
	 gBOgdfOVryzjs1i1GAb4Jd5X8PxHpHbvNGd55BoqB3vHhJhfMfoQCs9XKaAhRldRxpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6B1606A33A;
	Tue, 22 Dec 2026 02:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF6B1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S19;
	Tue, 22 Dec 2026 10:57:47 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Geethasowjanya Akula <gakula@marvell.com>
Cc: Bharat Bhushan <bbhushan2@marvell.com>, Ratheesh Kannoth <rkannoth@marvell.com>, Srujana Challa <schalla@marvell.com>, "linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: RE: [EXTERNAL] [PATCH] soc: marvell: octeontx2: add memory clobber to cn10k_lmt_flush()
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806014.1290947.2548792887002697674@otcaix.iscas.ac.cn>
In-Reply-To: <DM3PPF7732E70AE59E4862F59EC564025A8CD592@DM3PPF7732E70AE.namprd18.prod.outlook.com>
References: <179782992656.3852368.5931671207507157862@otcaix.iscas.ac.cn> <DM3PPF7732E70AE59E4862F59EC564025A8CD592@DM3PPF7732E70AE.namprd18.prod.outlook.com>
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
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S19
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOh7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYIkIc2x26xkF7I0E14v26ryj6s0DM28l
	Y4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr
	1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr0_
	Cr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2
	I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8I
	cVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjc
	xG0xvEwIxGrwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AF
	wI0_JF0_Jw1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s
	026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF
	0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42
	IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280
	aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8s0ePUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Hi Geetha,

With GCC 13.3 at -O2, the disassembly of the three affected objects is
identical before and after adding the "memory" clobber (all six steorl
instructions are unchanged). Adding "memory" only constrains compiler
reordering across the inline asm.

I do not have OcteonTX2 hardware to run packet-processing benchmarks, so
I look forward to your test results.

Regards,
Yang Wang

