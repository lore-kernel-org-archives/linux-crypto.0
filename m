Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796521363;
	b=uib9zeAiqpT68seDHGUFHZtzv6z5n6J0hImVKtyNQvu0J3OmySgvrvN+UDppoBpPALEG
	 P5wy+bm6fozCE2dxLcvvGCo372yBv7oIy72SHOx9Y13XsMEurqlxHku8ku4VsVlZMF7Oh
	 KDImtITzAjEEsEQt7tmXs0O5Utbo1g+puQBRk9b0JOKcuiQdJ5bf9fBW1bzEsh0HMUJJf
	 BtKtOTrkb4f3U+FNGdEccvig5b/PDaMthG7KnlborQaC5NZhB4SBoycbl6C1FTQ5mI7Ap
	 pvC+jbBGPwdTt6R9c9e9NCDSVqO6yvhOJjfgOU7gOXEgBdophjLeOlR1Y1LLFvTed2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796521363;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=aeklJcnYnVwzrYPUyr5NvL09UbH7R36WU/4KXmqEHhM=;
	b=1Cej8RjmfjdakLHjptTyX1v3dc8OPTLiOqMa60BstBkvBCqhsd9N5irkB+h5l2gpUA3V
	 Njh01ZuCju42ae7jUqzeS5w8CJlCQj0MkfEMcZLtvScFbyd1NsJ5wcH7x5kXBz9oAf/Bu
	 3VHvYWalePDP4tpMeu/wJH0gQyzVxWoPNchdrkVudwzZNc2uR9MyCWMRCmxS/KUz6RGXc
	 EvMvFKxRBIGxBPl2e/dbmUl3nNutagLebSwGW2uH+5Shy21LirrJYSJS7Jix/RPYlk7zD
	 yAxSzmPLLo4TwFYXQUT6nSm2GVSjVU9Is8v0Pyq1V+vhQkMtxMYWwwcjR6x/8cZ1Aag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=QSrXLFzf;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F74606A31F;
	Sun,  6 Dec 2026 01:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F74606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=QSrXLFzf
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fdb362b2;
	Sun, 6 Dec 2026 09:42:37 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: giovanni.cabiddu@intel.com
Cc: herbert@gondor.apana.org.au,
	davem@davemloft.net,
	tadeusz.struk@intel.com,
	bruce.w.allan@intel.com,
	john.griffin@intel.com,
	qat-linux@intel.com,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] crypto: qat - Fix potential bank resource leaks on initialization failure
Date: Sun,  6 Dec 2026 09:42:36 +0800
Message-Id: <20261206014236.3413217-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa249046f3c03a2kunm9585c69d98ab9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCS09PVh5IGh5NQk0ZTR5JHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=QSrXLFzfimL5olLxy6ClSX2DnC/2N5PcAnAvFeGOE6xoAuRvbV+WU+wgI6A9GCmh8x7mvpybuykp2ZWoxGDAk+YAjF6J+MLIxTHUOLSPFkwFJpKY5pMKuO9A6LeM6eZ6DU/AAZbfDP6b4wYo70JOTJjSqNNiQr5Oe86vRErVhWE=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=aeklJcnYnVwzrYPUyr5NvL09UbH7R36WU/4KXmqEHhM=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

If a later bank fails to initialize, transport setup frees the bank
array without releasing the rings and inflight counters of earlier
banks. The failing bank already unwinds its own allocations.

Clean up the successfully initialized banks before freeing the array.

This issue was found by our static analysis tool under development.

Fixes: a672a9dc872e ("crypto: qat - Intel(R) QAT transport code")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/crypto/intel/qat/qat_common/adf_transport.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/crypto/intel/qat/qat_common/adf_transport.c b/drivers/crypto/intel/qat/qat_common/adf_transport.c
index 1efdf46..6ed061e 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_transport.c
+++ b/drivers/crypto/intel/qat/qat_common/adf_transport.c
@@ -461,6 +461,8 @@ err:
 	return -ENOMEM;
 }
 
+static void cleanup_bank(struct adf_etr_bank_data *bank);
+
 /**
  * adf_init_etr_data() - Initialize transport rings for acceleration device
  * @accel_dev:  Pointer to acceleration device.
@@ -510,6 +512,8 @@ int adf_init_etr_data(struct adf_accel_dev *accel_dev)
 	return 0;
 
 err_bank_all:
+	while (i--)
+		cleanup_bank(&etr_data->banks[i]);
 	debugfs_remove(etr_data->debug);
 	kfree(etr_data->banks);
 err_bank:

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
-- 
2.53.0

