Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060109;
	b=5HIwYdOiaBpePd+nxNxcGwHXKMxsmEIesEWj6xY9oxrhcP82C2vNko06msOg3rpZFCrd
	 R1+3xi0IEFEYSNj8lkodXxdBoTQTf811UxDdQ4HW0hpC3zO262oYntiPe8ND3uMuFn6Ue
	 6g4nHaXEYGYPXcGU58ZFMlWr6NlmxDpCQ2lvDqr9VrKS5gZA/mZrcd0vBvK4vTbjd/CxM
	 sQex8HARvWg8ILFdVxagwZHuGsdu0dZFudF3rgeA0NS+UjVhZHSQPO19MMk3iESRrKROB
	 Wv5VUJUFHIeB9zDxLABpmsU0VTVJTRyTZ9xTznQjpQjSEHXvYgzV42NCVjpt9qWd7vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060109;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=uU9dWZwH+U9OsW+X3tau1x3AokfT17j6BDGBrOZdsh8=;
	b=RHwRzgfepbw3d9+3rvzJ4D0/obB2Hnl7GdVxT6QWtco/QuEB7QJUwFfv1LyT0bkIdwYa
	 Xk5a9fsXTYhBQNadqpNdXHkCM6pXWdD1cyHjoqE/6isRKKf1n6ifeiUYHOIbP9szstkwh
	 BPSb49U8v0kyWqjNV5aL+Dj7JBmF++IpkPzx+DYBHvGWly5cZeuYL5o3JLi8H0uAqK79G
	 xckjdB7w2qn+tVXoA9Kd5USllY++cXAlRiIHsqnINsktWiHb8qN6ffTD3F96DYCE3as4H
	 xUXY8nboorJW+owXQh9jJMFZcRd0tAvLHmjG+ZDnAsy1yoAsgir60fEfa8RAUJ91ujw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BEC42606A31D;
	Sat, 12 Dec 2026 07:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEC42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=uU9dWZwH+U9OsW+X3tau1x3AokfT17j6BD
	GBrOZdsh8=; b=kkdd3Ig2LkZBTKLIm1o4Ldb7lfu6UBl703nHKSDMdXu4xFhvjO
	2Z2g51kf0mJZbc7f6eHDpcBnXaPxN83IMrzAnayBN9R5EEVKwN4a9jxi/cExM+yp
	rehfdEetAVULSfZpZoFYx8Aup1OWpNQwEqsIt/LGY2u+eIMY5GrsSdDIk=
Received: from q.localdomain (unknown [113.200.174.35])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkC2e5L49RxrYuAnAA--.28481S2;
	Sat, 12 Dec 2026 15:21:40 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Tom Lendacky <thomas.lendacky@amd.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: Re: [PATCH v2] crypto: ccp - Reject MMIO resources that do not cover CCP registers
Date: Sat, 12 Dec 2026 15:21:28 +0800
Message-Id: <20261212072128.167112-1-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <c00d74a8-bdd9-4f27-9335-369596f291ef@amd.com>
References: <c00d74a8-bdd9-4f27-9335-369596f291ef@amd.com>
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
X-CM-TRANSID:BLQMCkC2e5L49RxrYuAnAA--.28481S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYL7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I
	6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Cr
	0_Gr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4Ir
	M2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjx
	v20xvE14v26r1Y6r17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1l
	F7xvr2IYc2Ij64vIr41lc2xSY4AK67AK6r4xMxAIw28IcxkI7VAKI48JMxAqzxv26xkF7I
	0En4kS14v26r126r1DMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_
	Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwI
	xGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWx
	JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcV
	C2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8xOz7UUUUU==
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUFCWscDt9TwwADs+

Hi Tom,

I observed the crash while fuzzing the CCP driver with a custom QEMU
device model. I'll withdraw the patch.

Thanks for taking the time to review it and explain how the BAR is
configured on AMD platforms.

Best regards,
Shuo Qin

