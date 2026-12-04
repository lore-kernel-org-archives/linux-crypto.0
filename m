Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373010;
	b=xxaqen+j7DW3NHtvV8VoIbV4deaOyP6QhrVIIQKSSHkSEjFC5KJT+/tmqeT6blISwXQq
	 B4zr/FWSTzdn+gAdo8Fu7BxX6UgfEjkG3GhGA4rEetFkk7ez2Dk1Un/aO0x0drycjGyAN
	 qDqwwuVX4iZo8d8toKowUWg1ztlLC/k22PgvMWvA8aXW35VUL+3XXrl2lz2t4mg5xfIqr
	 yml1uApR60SVPRQ+mXXDjU2SLCG8hWD/bqwhP/egfLb2/N9P5RZ779rZH4+HSuI0ehkrj
	 GOyZMM0rKCbJnvh6mPrxQ0m5lLgs57nYWIpFvQ+Fd85raKLNhkcKNcoxyJFg05cHbZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373010;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=a1pffu0J8jp89ARMn4ICjbde7xyLU+CJ93Ir1VBv70c=;
	b=28A5LTzaZhcTkH20TXoSBoOHZtRfBrOoh55HhA3jKokYuV/3/lZijDdsFdTZC0eGQkqj
	 i7wHC8mKRudmo22rBp8mPCmZypCAvjzaw+ncdoxiUxBkx/iXgLMP+7pSD98lhHVlvNUHk
	 PORnOXtjUOuu3n8O6hmkAuZVFRgIBnmZc3+K7Q5ev2EpXElRNkEgG901CBvGQFw+BQVnB
	 tXK9fTAO+g8AcA+bsvbMA9tCFP+XQyfybsLURyYAFB8BIywJPQmWxoOgOOFmpBGegdfPD
	 6MqXO0jvjwTUp8GVQrmukNcW2hTNpX0vfoZ4Gn1aEyQwASodrDX6GucHINi+yOoEtvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=itspjKDX;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E6B606A32F
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 08:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84E6B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=itspjKDX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=a1
	pffu0J8jp89ARMn4ICjbde7xyLU+CJ93Ir1VBv70c=; b=itspjKDXT+R4oqHYe4
	9FuJ14EVxKE764rA3qAfJRsvnEvi0PmZqKOXFmYyJJMg3LKpz6wpJodjmqJqXB0S
	5teuUKxamLZYAeyVT4z6Oy89+lPsj6DTw5N49+YDjvqSryFCWYhqaZ0NC5bbqCQP
	+lQGntXwPc11cT/puuX931rgk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3H6bSeRJrkSBsMQ--.20345S2;
	Fri, 04 Dec 2026 16:29:08 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: giovanni.cabiddu@intel.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	ahsan.atta@intel.com,
	tadeusz.struk@intel.com
Cc: qat-linux@intel.com,
	linux-crypto@vger.kernel.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] crypto: qat - fix error handling in adf_devmgr_add_dev()
Date: Fri,  4 Dec 2026 16:29:05 +0800
Message-Id: <20261204082905.1607915-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3H6bSeRJrkSBsMQ--.20345S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFWUXw4ruF47Wrykur15Arb_yoW8Ww17pF
	Z3Xas8Kr98trsrWrWjqw48W3W5Wayqvw13CFyjkw1I9w1avF1xG343KFyUtF98CFW8ZF4Y
	qFWYya17WrWkJ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U-TmgUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7RTykmsSedSjXgAA3w

The PF and guest VF path adds the device to accel_table before
allocating its ID map. If either allocation fails, the caller may
free the device while it is still linked in the table. A VF map
allocation failure also leaves the allocated ID reserved and
num_devices incremented.

Allocate the VF map before reserving an accelerator ID. Free the
map if ID allocation fails. Increment num_devices and add the
device to accel_table only after both steps succeed.

Found by a self-developed static analysis tool and compile-
test passed.

Fixes: ed8ccaef52fa ("crypto: qat - Add support for SRIOV")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/crypto/intel/qat/qat_common/adf_dev_mgr.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/intel/qat/qat_common/adf_dev_mgr.c b/drivers/crypto/intel/qat/qat_common/adf_dev_mgr.c
index 4e6d860c9a60..9d76d64d7722 100644
--- a/drivers/crypto/intel/qat/qat_common/adf_dev_mgr.c
+++ b/drivers/crypto/intel/qat/qat_common/adf_dev_mgr.c
@@ -159,18 +159,20 @@ int adf_devmgr_add_dev(struct adf_accel_dev *accel_dev,
 			}
 		}
 
-		list_add_tail(&accel_dev->list, &accel_table);
+		map = kzalloc_obj(*map);
+		if (!map) {
+			ret = -ENOMEM;
+			goto unlock;
+		}
+
 		accel_dev->accel_id = adf_find_free_id();
 		if (accel_dev->accel_id > ADF_MAX_DEVICES) {
+			kfree(map);
 			ret = -EFAULT;
 			goto unlock;
 		}
 		num_devices++;
-		map = kzalloc_obj(*map);
-		if (!map) {
-			ret = -ENOMEM;
-			goto unlock;
-		}
+		list_add_tail(&accel_dev->list, &accel_table);
 		map->bdf = ~0;
 		map->id = accel_dev->accel_id;
 		map->fake_id = map->id;
-- 
2.25.1

